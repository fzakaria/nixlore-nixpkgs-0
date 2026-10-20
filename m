From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grafana-alloy: use only the system CA store
Date: Tue, 20 Oct 2026 19:08:01 +0000
Message-ID: <576507.patch.9a08ca1ff2fe@nixpkgs.nixlore.dev>
In-Reply-To: <576507@nixpkgs.nixlore.dev>
References: <576507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576507/commits/9a08ca1ff2fe9661f1aa2ca391455edb4f90dcf9
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alloy imports golang.org/x/crypto/x509roots/fallback. That bundle
(2024-02-08) contains AAA Certificate Services and the eMudhra emSign
roots. Go uses it when no system roots load, for example in a container
without /etc/ssl. It does not get cacert updates.

Remove the import, so that TLS uses only the system CA store.

Assisted-by: Claude Code (claude-opus-5)
---
 pkgs/by-name/gr/grafana-alloy/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/gr/grafana-alloy/package.nix b/pkgs/by-name/gr/grafana-alloy/package.nix
index 734317fcbab8..99a6e84e4ed4 100644
--- a/pkgs/by-name/gr/grafana-alloy/package.nix
+++ b/pkgs/by-name/gr/grafana-alloy/package.nix
@@ -55,6 +55,10 @@ buildGoModule (finalAttrs: {
   patchPhase = ''
     cp -av ${finalAttrs.frontend}/share internal/web/ui/dist
 
+    # Use only the system CA store. The embedded fallback bundle does not get cacert updates.
+    substituteInPlace flowcmd/flowcmd.go \
+      --replace-fail '_ "golang.org/x/crypto/x509roots/fallback"' ""
+
     goSumBeylaVersion="$(grep beyla go.sum | head -1 | cut -d ' ' -f2)"
     if [[ "$goSumBeylaVersion" != "${beylaVersion}" ]];then
       echo "beyla version in go.sum ($goSumBeylaVersion) doesn't match the one set in the expression (${beylaVersion}), needs updating."
