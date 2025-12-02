From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] termbook: mark vulnerable
Date: Tue, 02 Dec 2025 00:18:29 +0000
Message-ID: <466984.patch.12c0ba84af51@nixpkgs.nixlore.dev>
In-Reply-To: <466984@nixpkgs.nixlore.dev>
References: <466984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466984/commits/12c0ba84af513a86fa3aaf9101967f2efb7b3f07
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unmaintained upstream; dependencies have security issues like:
* CVE-2020-26297
* CVE-2022-24713
* CVE-2024-58266
* CVE-2020-26235
* and 6 others

(cherry picked from commit ea3f21a911f4148c0de364d7824c77920c29bb62)
---
 pkgs/by-name/te/termbook/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/te/termbook/package.nix b/pkgs/by-name/te/termbook/package.nix
index f4ecd33b6bb6..6e28888f3e74 100644
--- a/pkgs/by-name/te/termbook/package.nix
+++ b/pkgs/by-name/te/termbook/package.nix
@@ -50,6 +50,14 @@ rustPlatform.buildRustPackage rec {
   meta = with lib; {
     description = "Runner for `mdbooks` to keep your documentation tested";
     mainProgram = "termbook";
+    knownVulnerabilities = [
+      "Unmaintained upstream; dependencies have security issues like:"
+      "CVE-2020-26297"
+      "CVE-2022-24713"
+      "CVE-2024-58266"
+      "CVE-2020-26235"
+      "and 6 others"
+    ];
     homepage = "https://github.com/Byron/termbook/";
     changelog = "https://github.com/Byron/termbook/blob/${src.rev}/CHANGELOG.md";
     license = licenses.asl20;
