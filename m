From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchurl, fetchgit: use `__structuredAttrs = true` and pass `curlOptsList` and `sparseCheckout` as lists
Date: Sat, 13 Dec 2025 11:38:10 +0000
Message-ID: <464475.c3649243193@nixpkgs.nixlore.dev>
In-Reply-To: <464475@nixpkgs.nixlore.dev>
References: <464475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464475#issuecomment-3649243193
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems this broke my fetcher. I bisected it and cd13136f036deb139311bbbb1d18544af42eec24 is the first bad commit.

```nix
fetchFromGitLab {
  domain = "mydomain";
  private = true;
  varPrefix = "MYPREFIX";
  # to show curl SSL trust anchors:
  curlOptsList = [ "--verbose" ];

  # usual attrs
  owner = "owner";
  repo = "repo";
  rev = "v${version}";
  hash = lib.fakeHash;
}
```

`curlOptsList = [ "--verbose" ]` gives me a bit more information. Before cd13136f03, fetching works and curl reports:

```
source> * SSL Trust Anchors:
source> *   CAfile: /nix/store/m65dckzfgr1lr90g5v6jx0iynnz38nsk-nss-cacert-3.115/etc/ssl/certs/ca-bundle.crt
```

With/after cd13136f03, it fails with:

```
source> * SSL Trust Anchors:
source> *   OpenSSL default paths (fallback)
...
source> * SSL certificate OpenSSL verify result: unable to get local issuer certificate (20)
source>   0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
source> * closing connection #0
source> curl: (60) SSL certificate OpenSSL verify result: unable to get local issuer certificate (20)
source> More details here: https://curl.se/docs/sslcerts.html
source>
source> curl failed to verify the legitimacy of the server and therefore could not
source> establish a secure connection to it. To learn more about this situation and
source> how to fix it, please visit the webpage mentioned above.
source> Warning: Problem (retrying all errors). Will retry in 1 second. 3 retries left.
...
```
