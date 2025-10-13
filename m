From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nats-streaming-server: drop
Date: Mon, 13 Oct 2025 20:59:59 +0000
Message-ID: <451793.patch.5652062f6811@nixpkgs.nixlore.dev>
In-Reply-To: <451793@nixpkgs.nixlore.dev>
References: <451793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451793/commits/5652062f6811338f517fe387a882075923d675a1
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

'nats-streaming-server' has been removed as critical bug fixes and security fixes will no longer be performed as of June of 2023
---
 .../na/nats-streaming-server/package.nix      | 30 -------------------
 pkgs/top-level/aliases.nix                    |  1 +
 2 files changed, 1 insertion(+), 30 deletions(-)
 delete mode 100644 pkgs/by-name/na/nats-streaming-server/package.nix

diff --git a/pkgs/by-name/na/nats-streaming-server/package.nix b/pkgs/by-name/na/nats-streaming-server/package.nix
deleted file mode 100644
index 9f6da2be4195..000000000000
--- a/pkgs/by-name/na/nats-streaming-server/package.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{
-  buildGoModule,
-  fetchFromGitHub,
-  lib,
-}:
-
-buildGoModule rec {
-  pname = "nats-streaming-server";
-  version = "0.25.6";
-
-  src = fetchFromGitHub {
-    rev = "v${version}";
-    owner = "nats-io";
-    repo = "nats-streaming-server";
-    sha256 = "sha256-i5fNxeJQXiyy+9NOGT1X68u9Pztxvnnba64rxIgjbZc=";
-  };
-
-  vendorHash = "sha256-r6RDHGAt83sKyMHvG3927rZroWdnTQFb8zTrmlc0W5U=";
-
-  # tests fail and ask to `go install`
-  doCheck = false;
-
-  meta = with lib; {
-    description = "NATS Streaming System Server";
-    license = licenses.asl20;
-    maintainers = [ maintainers.swdunlop ];
-    homepage = "https://nats.io/";
-    mainProgram = "nats-streaming-server";
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 48b601634ca9..36f48a0fd9bd 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1812,6 +1812,7 @@ mapAliases {
   namazu = throw "namazu has been removed, as it was broken"; # Added 2025-08-25
   nanoblogger = throw "nanoblogger has been removed as upstream stopped developement in 2013"; # Added 2025-09-10
   nasc = throw "'nasc' has been removed as it was unmaintained and depends on deprecated webkitgtk_4_0"; # Added 2025-10-09
+  nats-streaming-server = throw "'nats-streaming-server' has been removed as critical bug fixes and security fixes will no longer be performed as of June of 2023"; # added 2025-10-13
   ncdu_2 = ncdu; # Added 2022-07-22
   neardal = throw "neardal has been removed because it has been marked as broken since at least November 2024."; # Added 2025-09-29
   neocities-cli = neocities; # Added 2024-07-31
