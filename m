From: "cideM" <cideM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-mockery: 3.5.5 -> 3.6.1
Date: Fri, 21 Nov 2025 09:15:49 +0000
Message-ID: <461036.c3562103151@nixpkgs.nixlore.dev>
In-Reply-To: <461036@nixpkgs.nixlore.dev>
References: <461036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461036#issuecomment-3562103151
X-GitHub-Login: cideM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The last time we had such an issue was with a major version. Back then a mockery_v2 was provided for a limited time. In this case it's a minor version upgrade.

In this case, this tiny patch does the trick:
```diff
diff --git pkgs/by-name/op/opencloud/package.nix pkgs/by-name/op/opencloud/package.nix
index efb29b0847ec..82d49056b57f 100644
--- pkgs/by-name/op/opencloud/package.nix
+++ pkgs/by-name/op/opencloud/package.nix
@@ -40,6 +40,8 @@ buildGoModule rec {
   postPatch = ''
     echo "${bingoBinsMakefile}" >.bingo/Variables.mk
 
+    echo "include-auto-generated: true" >> protogen/.mockery.yaml
+
     # tries to build web assets, done separately
     substituteInPlace services/idp/Makefile \
       --replace-fail 'node-generate-prod: assets' 'node-generate-prod:'
```

It's simply applying the fix [suggested by Mockery](https://vektra.github.io/mockery/v3.6/faq/#error-interface-not-found-in-source). 

I don't know anything about `opencloud` but I tried to quickly see if I can reproduce the issue in the source by bumping the Mockery dependency but the project isn't trivial to run in 10min before work.

CC @K900 @christoph-heiss
