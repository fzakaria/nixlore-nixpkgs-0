From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 044/100] nexusmods-app: use a fixed build date
Date: Tue, 07 Oct 2025 16:54:51 +0000
Message-ID: <449567.patch.a05d07462782@nixpkgs.nixlore.dev>
In-Reply-To: <449567@nixpkgs.nixlore.dev>
References: <449567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449567/commits/a05d074627827caaef714511e228571d511e63c3
X-GitHub-Login: stuct
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Improve build reproducibility by specifying a fixed build date
(the unix epoch).

(cherry picked from commit a5e5bad4cfa8bd312df1478eb7904248ec6460e4)
---
 pkgs/by-name/ne/nexusmods-app/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ne/nexusmods-app/package.nix b/pkgs/by-name/ne/nexusmods-app/package.nix
index 78844433d9d4..be18d5713f93 100644
--- a/pkgs/by-name/ne/nexusmods-app/package.nix
+++ b/pkgs/by-name/ne/nexusmods-app/package.nix
@@ -75,6 +75,11 @@ buildDotnetModule (finalAttrs: {
     # for some reason these tests fail (intermittently?) with a zero timestamp
     touch tests/NexusMods.UI.Tests/WorkspaceSystem/*.verified.png
 
+    # Specify a fixed date to improve build reproducibility
+    echo "1970-01-01T00:00:00Z" >buildDate.txt
+    substituteInPlace src/NexusMods.Sdk/NexusMods.Sdk.csproj \
+      --replace-fail '$(BaseIntermediateOutputPath)buildDate.txt' "$(realpath buildDate.txt)"
+
     unix2dos src/NexusMods.Games.FileHashes/NexusMods.Games.FileHashes.csproj
     unix2dos src/NexusMods.Networking.NexusWebApi/NexusMods.Networking.NexusWebApi.csproj
   '';
