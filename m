From: "Pierre Roux" <pierre.roux@onera.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coqPackages.trakt: now uses dune
Date: Sat, 09 May 2026 07:52:03 +0000
Message-ID: <518303.patch.153b86ec54f2@nixpkgs.nixlore.dev>
In-Reply-To: <518303@nixpkgs.nixlore.dev>
References: <518303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518303/commits/153b86ec54f2d8fbad7e89206df31b0ff957c9e3
X-GitHub-Login: proux01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/coq-modules/trakt/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/coq-modules/trakt/default.nix b/pkgs/development/coq-modules/trakt/default.nix
index c0de83cdab4e..786ab879f697 100644
--- a/pkgs/development/coq-modules/trakt/default.nix
+++ b/pkgs/development/coq-modules/trakt/default.nix
@@ -10,6 +10,7 @@
 mkCoqDerivation {
   pname = "trakt";
   owner = "ecranceMERCE";
+  opam-name = "rocq-trakt";
 
   release."1.0".sha256 = "sha256-Qhw5fWFYxUFO2kIWWz/og+4fuy9aYG27szfNk3IglhY=";
   release."1.1".sha256 = "sha256-JmrtM9WcT8Bfy0WZCw8xdubuMomyXmfLXJwpnCNrvsg=";
@@ -42,6 +43,8 @@ mkCoqDerivation {
     stdlib
   ];
 
+  useDuneifVersion = v: v != null && (v == "dev" || lib.versions.isGt "1.2.1" v);
+
   meta = {
     description = "Generic goal preprocessing tool for proof automation tactics in Coq";
     maintainers = with lib.maintainers; [ siraben ];
