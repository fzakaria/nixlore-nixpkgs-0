From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-away: ship snippets
Date: Mon, 08 Sep 2025 20:47:30 +0000
Message-ID: <441302.patch.2cfab160c7b9@nixpkgs.nixlore.dev>
In-Reply-To: <441302@nixpkgs.nixlore.dev>
References: <441302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441302/commits/2cfab160c7b9825232f5b08d5ae42b1d583dd405
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/go-away/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/go/go-away/package.nix b/pkgs/by-name/go/go-away/package.nix
index f749695c73ed..b9ca2a2dcec6 100644
--- a/pkgs/by-name/go/go-away/package.nix
+++ b/pkgs/by-name/go/go-away/package.nix
@@ -52,6 +52,11 @@ buildGoModule (finalAttrs: {
     "cmd/go-away"
   ];
 
+  postInstall = ''
+    mkdir -p $out/lib/go-away
+    cp -rv examples/snippets $out/lib/go-away/
+  '';
+
   meta = {
     changelog = "https://git.gammaspectra.live/git/go-away/releases/tag/${finalAttrs.src.tag}";
     description = "Self-hosted abuse detection and rule enforcement against low-effort mass AI scraping and bots";
