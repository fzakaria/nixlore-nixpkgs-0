From: "Jonathan Gopel" <jgopel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/security/pki: add /etc/ssl/cert.pem compatibility link
Date: Sun, 22 Nov 2026 06:02:17 +0000
Message-ID: <591603.patch.b71a12b9a715@nixpkgs.nixlore.dev>
In-Reply-To: <591603@nixpkgs.nixlore.dev>
References: <591603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591603/commits/b71a12b9a7156eaf4f8f102be910126c71c1b9ec
X-GitHub-Login: jgopel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Prior to this changeset, there is a common root certificates location
that is not supported. There are compatibility links in place for other
OS layouts - Debian, Fedora, etc. However, there is none for the
location that is commonly used for Alpine and vendored OpenSSL builds.

This changeset adds a link to the root certificates in that location,
`/etc/ssl/cert.pem`.

I encountered this issue when trying to make an HTTP request through a
uv-downloaded Python install. `uv` downloads a standalone Python binary.
This binary uses a vendored OpenSSL which expects the certs in this
arrangement. This issue can be reproduced as follows:

```
uv python install 3.13
uv run --python-preference only-managed --python 3.13 python -c \
  'import urllib.request; urllib.request.urlopen("https://github.com")'
```

Assisted-by: amp (Opus 5.5)
---
 nixos/modules/security/ca.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/security/ca.nix b/nixos/modules/security/ca.nix
index 1741e30c7e86..e664c6c3da82 100644
--- a/nixos/modules/security/ca.nix
+++ b/nixos/modules/security/ca.nix
@@ -111,6 +111,9 @@ in
       # CentOS/Fedora compatibility.
       environment.etc."pki/tls/certs/ca-bundle.crt".source = caBundle;
 
+      # Alpine and `python-build-standalone` compatibility.
+      environment.etc."ssl/cert.pem".source = caBundle;
+
       # P11-Kit trust source.
       environment.etc."ssl/trust-source".source = "${cacertPackage.p11kit}/etc/ssl/trust-source";
     })
