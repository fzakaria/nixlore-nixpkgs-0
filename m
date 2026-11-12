From: "snue" <snue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.botocore: use certifi for the CA bundle
Date: Thu, 12 Nov 2026 22:00:32 +0000
Message-ID: <576583.r5882680018@nixpkgs.nixlore.dev>
In-Reply-To: <576583@nixpkgs.nixlore.dev>
References: <576583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576583#pullrequestreview-5882680018
X-GitHub-Login: snue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I verified this works and does what it says. The `certifi` dependency is used. I couldn't nixpkgs-review the PR as the staging build is a bit much and also fails.

```
=== verdict ===
  [PASS] with-env: certifi is importable (PR adds it as dependency)
  [PASS] with-env: botocore CA bundle is certifi.where() == NIX_SSL_CERT_FILE
  [PASS] with-env: TLS handshake SUCCEEDS against the probe-CA server
  [PASS] no-env: certifi falls back to the system CA bundle
  [PASS] no-env: handshake REJECTED (probe CA not in system bundle)
  [PASS] no-certifi: botocore falls back to its own botocore/cacert.pem
  [PASS] no-certifi: NIX_SSL_CERT_FILE ignored (handshake REJECTED)
all 7 checks passed: this botocore takes its CA bundle from certifi and therefore honours NIX_SSL_CERT_FILE
```

Thanks for the improved fix!

Reviewed-by: snue <snue@users.noreply.github.com>
