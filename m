From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] mautrix-twitter: init at 26.09
Date: Sun, 25 Oct 2026 23:27:07 +0000
Message-ID: <579016.patch.ac9f59dd519d@nixpkgs.nixlore.dev>
In-Reply-To: <579016@nixpkgs.nixlore.dev>
References: <579016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579016/commits/ac9f59dd519d32980357c606eb21513001097192
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mautrix-twitter/package.nix | 82 +++++++++++++++++++++
 1 file changed, 82 insertions(+)
 create mode 100644 pkgs/by-name/ma/mautrix-twitter/package.nix

diff --git a/pkgs/by-name/ma/mautrix-twitter/package.nix b/pkgs/by-name/ma/mautrix-twitter/package.nix
new file mode 100644
index 000000000000..043a9fb19141
--- /dev/null
+++ b/pkgs/by-name/ma/mautrix-twitter/package.nix
@@ -0,0 +1,82 @@
+{
+  lib,
+  stdenv,
+  buildGoModule,
+  fetchFromGitHub,
+  olm,
+  versionCheckHook,
+  # This option enables the use of an experimental pure-Go implementation of
+  # the Olm protocol instead of libolm for end-to-end encryption. Using goolm
+  # is not recommended by the mautrix developers, but they are interested in
+  # people trying it out in non-production-critical environments and reporting
+  # any issues they run into.
+  withGoolm ? false,
+  nix-update-script,
+}:
+
+let
+  cppStdLib = if stdenv.hostPlatform.isDarwin then "-lc++" else "-lstdc++";
+in
+buildGoModule (finalAttrs: {
+  pname = "mautrix-twitter";
+  version = "26.09";
+  tag = "v0.${lib.replaceStrings [ "." ] [ "" ] finalAttrs.version}.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "mautrix";
+    repo = "twitter";
+    tag = finalAttrs.tag;
+    hash = "sha256-reUzyhigVZM9IqYGHMOTdTT0UTD9oAEJkeqUFvGmGvM=";
+  };
+
+  vendorHash = "sha256-tePfW71Rd1krac2+UQK7JhyyKqkyAGyMkXh1knvtZUM=";
+
+  buildInputs = (lib.optional (!withGoolm) olm) ++ (lib.optional withGoolm stdenv.cc.cc.lib);
+
+  tags = lib.optional withGoolm "goolm";
+
+  env = lib.optionalAttrs withGoolm {
+    CGO_LDFLAGS = toString [ cppStdLib ];
+  };
+
+  ldflags = [
+    "-X"
+    "main.Tag=${finalAttrs.tag}"
+  ];
+
+  doCheck = true;
+  preCheck = ''
+    # Needed by the tests to be able to find libstdc++
+    export LD_LIBRARY_PATH="${stdenv.cc.cc.lib}/lib:$LD_LIBRARY_PATH"
+  ''
+  + (lib.optionalString (!withGoolm) ''
+    # When using libolm, the tests need explicit linking to libstdc++
+    export CGO_LDFLAGS="${cppStdLib}"
+  '');
+
+  # currently failing upstream
+  checkFlags = [
+    "-skip=^TestRunXChatInboxCatchupDoesNotAdvancePastBlockedGap$"
+  ];
+
+  postCheck = ''
+    unset LD_LIBRARY_PATH
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    homepage = "https://github.com/mautrix/twitter";
+    description = "Matrix-Twitter DM puppeting bridge";
+    license = lib.licenses.agpl3Plus;
+    maintainers = with lib.maintainers; [
+      logn
+    ];
+    mainProgram = "mautrix-twitter";
+  };
+})
