From: "AkosSeres" <seresakos2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] signal-cli: prefer IPv4 for Gradle on Darwin
Date: Mon, 21 Sep 2026 20:55:59 +0000
Message-ID: <565650.patch.01a094508bbc@nixpkgs.nixlore.dev>
In-Reply-To: <565650@nixpkgs.nixlore.dev>
References: <565650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565650/commits/01a094508bbc110ffcd5d5a6762a9123e477fbaa
X-GitHub-Login: AkosSeres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/signal-cli/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/si/signal-cli/package.nix b/pkgs/by-name/si/signal-cli/package.nix
index 0e8d93d5c7e6..d7132039809a 100644
--- a/pkgs/by-name/si/signal-cli/package.nix
+++ b/pkgs/by-name/si/signal-cli/package.nix
@@ -49,6 +49,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   __darwinAllowLocalNetworking = true;
 
+  # Prefer IPv4 to fix sandboxed Darwin builds.
+  env = lib.optionalAttrs stdenv.hostPlatform.isDarwin {
+    JAVA_TOOL_OPTIONS = "-Djava.net.preferIPv4Stack=true";
+  };
+
   # Use the JDK for building
   gradleFlags = [
     "-Dfile.encoding=utf-8"
