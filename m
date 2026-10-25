From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] mautrix-irc: init at 0-unstable-2026-09-16
Date: Sun, 25 Oct 2026 23:27:05 +0000
Message-ID: <579016.patch.0d44b5934a70@nixpkgs.nixlore.dev>
In-Reply-To: <579016@nixpkgs.nixlore.dev>
References: <579016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579016/commits/0d44b5934a70b56c8ca23c4c74c7dc1319f49bb9
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mautrix-irc/package.nix | 72 +++++++++++++++++++++++++
 1 file changed, 72 insertions(+)
 create mode 100644 pkgs/by-name/ma/mautrix-irc/package.nix

diff --git a/pkgs/by-name/ma/mautrix-irc/package.nix b/pkgs/by-name/ma/mautrix-irc/package.nix
new file mode 100644
index 000000000000..d68743265998
--- /dev/null
+++ b/pkgs/by-name/ma/mautrix-irc/package.nix
@@ -0,0 +1,72 @@
+{
+  lib,
+  stdenv,
+  buildGoModule,
+  fetchFromGitHub,
+  olm,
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
+  pname = "mautrix-irc";
+  version = "0-unstable-2026-09-16";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "mautrix";
+    repo = "irc";
+    rev = "b27a77861ab7b6bb3c01677d27a4818f22f8fe6a";
+    hash = "sha256-t1m60RGN14/YJ3oc2ZCI2YGYj+mo70Fn+JDkj+Nf7h4=";
+  };
+
+  vendorHash = "sha256-5yZi/BuAPe2q07b0rVH2ls9Cc5VPCVGjZePsnDC3sl4=";
+
+  buildInputs = (lib.optional (!withGoolm) olm) ++ (lib.optional withGoolm stdenv.cc.cc.lib);
+
+  tags = lib.optional withGoolm "goolm";
+
+  env = lib.optionalAttrs withGoolm {
+    CGO_LDFLAGS = toString [ cppStdLib ];
+  };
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
+  # fails without specific test data
+  # checkFlags = [
+  #   "-skip=^TestGetEventsEventQueueResponse$"
+  # ];
+
+  postCheck = ''
+    unset LD_LIBRARY_PATH
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    homepage = "https://github.com/mautrix/irc";
+    description = "Matrix-IRC puppeting bridge";
+    license = lib.licenses.agpl3Plus;
+    maintainers = with lib.maintainers; [
+      logn
+    ];
+    mainProgram = "mautrix-irc";
+  };
+})
