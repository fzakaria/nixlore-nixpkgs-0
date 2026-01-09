From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librttopo: change src to gitlab mirror
Date: Fri, 09 Jan 2026 18:26:42 +0000
Message-ID: <478160.c3730082341@nixpkgs.nixlore.dev>
In-Reply-To: <478160@nixpkgs.nixlore.dev>
References: <478160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478160#issuecomment-3730082341
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I'm missing something -- I can't seem to grab from that using fetchFromGitea.

For this diff:
```
diff --git a/pkgs/by-name/li/librttopo/package.nix b/pkgs/by-name/li/librttopo/package.nix
index 030b3f17ab8c..0a53cdc002d2 100644
--- a/pkgs/by-name/li/librttopo/package.nix
+++ b/pkgs/by-name/li/librttopo/package.nix
@@ -17,7 +17,7 @@ stdenv.mkDerivation rec {
   ];

   src = fetchFromGitea {
-    domain = "git.osgeo.org/gitea";
+    domain = "gitea.osgeo.org";
     owner = "rttopo";
     repo = "librttopo";
     rev = "librttopo-${version}";
```

I get this error:
```
source> structuredAttrs is enabled
source>
source> trying https://gitea.osgeo.org/rttopo/librttopo/archive/librttopo-1.1.0.tar.gz
source>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
source>                                  Dload  Upload   Total   Spent    Left  Speed
source>   0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
source> curl: (22) SSL certificate OpenSSL verify result: unable to get local issuer certificate (20)
source> Warning: Problem (retrying all errors). Will retry in 1 second. 3 retries left.
source>   0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
source> curl: (22) SSL certificate OpenSSL verify result: unable to get local issuer certificate (20)
source> Warning: Problem (retrying all errors). Will retry in 2 seconds. 2 retries
source> Warning: left.
source>   0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
source> curl: (22) SSL certificate OpenSSL verify result: unable to get local issuer certificate (20)
source> Warning: Problem (retrying all errors). Will retry in 4 seconds. 1 retry left.
source>   0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
source> curl: (22) SSL certificate OpenSSL verify result: unable to get local issuer certificate (20)
source> error: cannot download source from any mirror
```

Note that I think the error is misleading. https://gitea.osgeo.org/rttopo/librttopo/archive/librttopo-1.1.0.tar.gz takes me to a 404.

The version is listed under tags and the domain is a gitea instance, so I'm not really sure why this isn't working.
