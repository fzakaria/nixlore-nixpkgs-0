From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openssl: add enableFIPS feature
Date: Mon, 15 Jun 2026 15:08:40 +0000
Message-ID: <453273.rc3414517003@nixpkgs.nixlore.dev>
In-Reply-To: <453273.patch.dd29e76309e2@nixpkgs.nixlore.dev>
References: <453273@nixpkgs.nixlore.dev> <453273.patch.dd29e76309e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453273#discussion_r3414517003
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openssl/3.1/use-etc-ssl-certs.patch b/pkgs/development/libraries/openssl/3.1/use-etc-ssl-certs.patch
> @@ -0,0 +1,12 @@
> [...]
> +--- a/include/internal/cryptlib.h
> ++++ b/include/internal/cryptlib.h
> +@@ -68,7 +68,7 @@ DEFINE_LHASH_OF_EX(MEM);
> + # ifndef OPENSSL_SYS_VMS
> + #  define X509_CERT_AREA          OPENSSLDIR
> + #  define X509_CERT_DIR           OPENSSLDIR "/certs"
> +-#  define X509_CERT_FILE          OPENSSLDIR "/cert.pem"
> ++#  define X509_CERT_FILE          "/etc/ssl/certs/ca-certificates.crt"

```suggestion
+#  define X509_CERT_FILE          OPENSSLDIR "/cert.pem"
```

and drv:

```
postPatch = ''
  substituteInPlace include/internal/cryptlib.h \
    --replace-fail "OPENSSLDIR \"/cert.pem\"" "${pkgs.cacert}/etc/ssl/certs/ca-bundle.crt"
'';```
