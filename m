From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/31] emacs: add a NixOS test
Date: Mon, 28 Sep 2026 02:03:11 +0000
Message-ID: <567720.patch.bd18cd2a26fc@nixpkgs.nixlore.dev>
In-Reply-To: <567720@nixpkgs.nixlore.dev>
References: <567720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567720/commits/bd18cd2a26fc5598e665750047dd11c97db4cc4f
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/emacs/default.nix                 | 132 ++++++++++++++++++
 nixos/tests/emacs/nixos.el                    |  90 ++++++++++++
 .../applications/editors/emacs/make-emacs.nix |   5 +
 4 files changed, 228 insertions(+)
 create mode 100644 nixos/tests/emacs/default.nix
 create mode 100644 nixos/tests/emacs/nixos.el

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 5b2eb1e4fc9d..7be797ca53e7 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -595,6 +595,7 @@ in
   ejabberd = runTest ./xmpp/ejabberd.nix;
   elk = handleTestOn [ "x86_64-linux" ] ./elk.nix { };
   elk-zone = runTest ./web-apps/elk.nix;
+  emacs = runTest ./emacs;
   emacs-daemon = runTest ./emacs-daemon.nix;
   endlessh = runTest ./endlessh.nix;
   endlessh-go = runTest ./endlessh-go.nix;
diff --git a/nixos/tests/emacs/default.nix b/nixos/tests/emacs/default.nix
new file mode 100644
index 000000000000..7740024b627b
--- /dev/null
+++ b/nixos/tests/emacs/default.nix
@@ -0,0 +1,132 @@
+{
+  lib,
+  nodes,
+  ...
+}:
+
+{
+  name = "emacs";
+  meta.maintainers = lib.teams.emacs.members;
+
+  defaults =
+    {
+      lib,
+      pkgs,
+      config,
+      ...
+    }:
+    {
+      options.tests.emacs = {
+        package = lib.mkPackageOption pkgs "Emacs" {
+          default = [ "emacs" ];
+          example = [ "emacs-nox" ];
+        };
+        wrappedPackage = lib.mkOption {
+          type = lib.types.package;
+          default = config.tests.emacs.package.pkgs.withPackages (epkgs: [
+            epkgs.project-nix-store
+          ]);
+          defaultText = lib.literalExpression ''
+            package.pkgs.withPackages (epkgs: [ epkgs.project-nix-store ])
+          '';
+          readOnly = true;
+          description = "Emacs wrapped by withPackages.";
+        };
+      };
+    };
+
+  nodes.local =
+    {
+      pkgs,
+      config,
+      lib,
+      ...
+    }:
+    let
+      cfg = config.tests.emacs;
+      mkEpkg = import ../../../pkgs/applications/editors/emacs/build-support/tests/mk-epkg.nix {
+        inherit lib;
+      };
+    in
+    {
+      environment.systemPackages = [
+        # Make sure closure of this machine contains both unwrapped and wrapped Emacs
+        # so that we can run them in the test script.
+        cfg.wrappedPackage
+
+        # Tests
+        (cfg.package.pkgs.callPackage (mkEpkg {
+          pname = "nixos";
+          src = ./nixos.el;
+        }) { })
+      ]
+      ++ [
+        cfg.package.pkgs.orderless
+        pkgs.cmatrix
+      ];
+      users.users.root.packages = [
+        cfg.package.pkgs.dash
+        pkgs.hello
+      ];
+
+      environment.etc.ssh-private-key = {
+        source = (import ../ssh-keys.nix pkgs).snakeOilEd25519PrivateKey;
+        mode = "0600";
+      };
+      programs.ssh.extraConfig = ''
+        StrictHostKeyChecking=no
+        IdentityFile=/etc/${config.environment.etc.ssh-private-key.target}
+      '';
+      systemd.targets.network-online.wantedBy = [ "multi-user.target" ];
+      systemd.services.wait-ssh-to-remote = {
+        description = "Wait for SSH to Remote";
+        documentation = [
+          "https://systemd.io/NETWORK_ONLINE/#modifying-the-meaning-of-network-onlinetarget"
+          "man:systemd.special(7)"
+        ];
+        after = [ "nss-lookup.target" ];
+        before = [ "network-online.target" ];
+        wantedBy = [ "network-online.target" ];
+        serviceConfig = {
+          Type = "oneshot";
+          RemainAfterExit = true;
+        };
+        path = [ config.programs.ssh.package ];
+        script = ''
+          until ssh -o ConnectTimeout=1 ${nodes.remote.networking.hostName} true
+          do
+            sleep 1
+          done
+        '';
+      };
+
+      environment.sessionVariables = {
+        EMACS_TEST_VERBOSE = 1; # Make ERT output verbose
+      };
+    };
+
+  nodes.remote = { pkgs, ... }: {
+    environment.systemPackages = [
+      pkgs.sl
+    ];
+    security.sudo.enable = true;
+
+    services.openssh.enable = true;
+    users.users.root.openssh.authorizedKeys.keys = [
+      (import ../ssh-keys.nix pkgs).snakeOilEd25519PublicKey
+    ];
+  };
+
+  testScript = ''
+    start_all()
+
+    for machine in (local, remote):
+      machine.wait_for_unit("default.target")
+
+    for emacs in (
+      "${lib.getExe nodes.local.tests.emacs.package}",
+      "${lib.getExe nodes.local.tests.emacs.wrappedPackage}",
+    ):
+      local.succeed(f'{emacs} --batch --load=nixos --funcall=ert-run-tests-batch-and-exit')
+  '';
+}
diff --git a/nixos/tests/emacs/nixos.el b/nixos/tests/emacs/nixos.el
new file mode 100644
index 000000000000..58c0c63fa439
--- /dev/null
+++ b/nixos/tests/emacs/nixos.el
@@ -0,0 +1,90 @@
+;;; nixos.el --- Emacs tests related to Nix or NixOS  -*- lexical-binding: t; -*-
+
+;; Version: 0.1.0
+;; Package-Requires: ((emacs "29.1"))
+;; URL: https://example.com
+
+;;; Commentary:
+
+;; Emacs tests related to Nix or NixOS.
+
+;;; Code:
+
+(require 'ert)
+(eval-when-compile (require 'cl-lib))
+(require 'woman)
+(require 'info)
+
+;;;; Utils
+
+(defun nixos--locate-eln-file (library)
+  "Locate the natively-compiled LIBRARY file."
+  (declare-function comp-el-to-eln-rel-filename "comp.c")
+  (locate-eln-file (comp-el-to-eln-rel-filename (find-library-name library))))
+
+(defun nixos--ancestor-dir-of-file-p (dir file)
+  "Return t if DIR is an ancestor of FILE."
+  (locate-dominating-file file
+                          (lambda (current-dir)
+                            (string= current-dir (file-name-as-directory dir)))))
+
+(defun nixos--in-nix-profiles-p (file)
+  "Return t if FILE is in nix profiles."
+  (declare-function nix--profile-paths "site-start")
+  (cl-loop for profile-dir in (nix--profile-paths)
+           thereis (nixos--ancestor-dir-of-file-p profile-dir file)))
+
+;;;; Tests
+
+(ert-deftest nixos-packages-in-nix-profiles-are-available ()
+  (ert-info ("nix system profile")
+    (should (package-installed-p 'orderless)))
+  (ert-info ("nix user profile")
+    (should (package-installed-p 'dash))))
+
+(ert-deftest nixos-aot-native-comp-eln-files-of-packages-in-nix-profiles-are-available ()
+  (skip-unless (native-comp-available-p))
+  (ert-info ("nix system profile")
+    (should (nixos--in-nix-profiles-p (nixos--locate-eln-file "orderless"))))
+  (ert-info ("nix user profile")
+    (should (nixos--in-nix-profiles-p (nixos--locate-eln-file "dash")))))
+
+(ert-deftest nixos-woman-can-find-manuals-in-nix-profiles ()
+  (ert-info ("nix system profile")
+    (should (woman-file-name "cmatrix")))
+  (ert-info ("nix user profile")
+    (should (woman-file-name "hello"))))
+
+(ert-deftest nixos-info-manuals-of-packages-in-nix-profiles-are-available ()
+  "Test https://debbugs.gnu.org/cgi/bugreport.cgi?bug=81105."
+  (unless package--activated
+    (package-activate-all))
+  (ert-info ("nix system profile")
+    (should (Info-find-file "orderless" t)))
+  (ert-info ("nix user profile")
+    (should (Info-find-file "dash" t))))
+
+(ert-deftest nixos-tramp-knows-nix-specific-path ()
+  ;; Security wrappers are added to two PATH dirs:
+  ;;   /run/wrappers/bin/ and /run/current-system/sw/bin.
+  ;; So, in addition to testing if the security wrapper can be found,
+  ;; we also test if the found security wrapper is the right one.
+  (cl-loop
+   for (program program-dir) in '(("sl")
+                                  ("sudo" "/run/wrappers/bin"))
+   do
+   (ert-info ((format "program %s is found remotely" program))
+     (let ((found-program (let ((default-directory "/ssh:remote:"))
+                            (executable-find program t))))
+       (should found-program)
+       (when program-dir
+         (should (equal found-program
+                        (expand-file-name program program-dir))))))))
+
+(provide 'nixos)
+
+;;; nixos.el ends here
+
+;; Local Variables:
+;; checkdoc-force-docstrings-flag: nil
+;; End:
diff --git a/pkgs/applications/editors/emacs/make-emacs.nix b/pkgs/applications/editors/emacs/make-emacs.nix
index 346bfcd98824..435e2750b213 100644
--- a/pkgs/applications/editors/emacs/make-emacs.nix
+++ b/pkgs/applications/editors/emacs/make-emacs.nix
@@ -485,6 +485,11 @@ stdenv.mkDerivation (finalAttrs: {
     pkgs = lib.recurseIntoAttrs (emacsPackagesFor finalAttrs.finalPackage);
     tests = {
       inherit (nixosTests) emacs-daemon;
+      nixos = nixosTests.emacs.extendNixOS {
+        module = {
+          tests.emacs.package = finalAttrs.finalPackage;
+        };
+      };
       withPackages = callPackage ./build-support/tests/with-packages.nix {
         emacs = finalAttrs.finalPackage;
       };
