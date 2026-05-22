From: "superherointj" <sergiomarcelo@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bun: add hello test
Date: Fri, 22 May 2026 12:46:34 +0000
Message-ID: <523017.patch.a8fe85da424e@nixpkgs.nixlore.dev>
In-Reply-To: <523017@nixpkgs.nixlore.dev>
References: <523017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523017/commits/a8fe85da424e35fee27ab26d6b89196819172189
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/bun/package.nix     |  2 ++
 pkgs/by-name/bu/bun/tests/hello.nix | 26 ++++++++++++++++++++++++++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/bu/bun/tests/hello.nix

diff --git a/pkgs/by-name/bu/bun/package.nix b/pkgs/by-name/bu/bun/package.nix
index 928ec621b10e..76fd5c1b6e0f 100644
--- a/pkgs/by-name/bu/bun/package.nix
+++ b/pkgs/by-name/bu/bun/package.nix
@@ -6,6 +6,7 @@
   unzip,
   installShellFiles,
   makeWrapper,
+  callPackage,
   openssl,
   writeShellScript,
   curl,
@@ -114,6 +115,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
         update-source-version "bun" "$NEW_VERSION" --ignore-same-version --source-key="sources.$platform"
       done
     '';
+    tests.hello = callPackage ./tests/hello.nix { bun = finalAttrs.finalPackage; };
   };
   meta = {
     homepage = "https://bun.sh";
diff --git a/pkgs/by-name/bu/bun/tests/hello.nix b/pkgs/by-name/bu/bun/tests/hello.nix
new file mode 100644
index 000000000000..a5a2caf13d33
--- /dev/null
+++ b/pkgs/by-name/bu/bun/tests/hello.nix
@@ -0,0 +1,26 @@
+{
+  bun,
+  runCommand,
+  writeText,
+  testers,
+}:
+
+testers.testEqualContents {
+  assertion = "bun compiles a hello world binary that prints the correct version";
+  expected = writeText "expected" "Hello from Bun v${bun.version}\n";
+  actual =
+    runCommand "actual"
+      {
+        nativeBuildInputs = [ bun ];
+        meta.timeout = 120;
+      }
+      ''
+        cat >hello.ts <<'EOF'
+        console.log("Hello from Bun v" + Bun.version);
+        EOF
+
+        bun build --compile hello.ts --outfile hello
+
+        ./hello > $out
+      '';
+}
