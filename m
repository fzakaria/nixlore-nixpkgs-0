From: "wav" <wav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dotnet-sdk-setup-hook: fix case where ln fails because file exists
Date: Tue, 30 Sep 2025 01:31:23 +0000
Message-ID: <446541.c3349612248@nixpkgs.nixlore.dev>
In-Reply-To: <446541@nixpkgs.nixlore.dev>
References: <446541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446541#issuecomment-3349612248
X-GitHub-Login: wav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see. I ran the following

```shell
cd ./project
nix-build -A fetch-deps
./result # link to fetch-deps script
```

The impact on my `deps.json` was that offending `microsoft.aspnetcore.app.ref` was been removed.

```diff
diff --git a/api/deps.json b/api/deps.json
index b57057d..6102966 100644
--- a/api/deps.json
+++ b/api/deps.json
@@ -44,11 +44,6 @@
     "version": "2.71.0",
     "hash": "sha256-eHpibB+2MzHJEppSstnYf/8ypmAwQJu8LvhlOeNvE04="
   },
-  {
-    "pname": "Microsoft.AspNetCore.App.Ref",
-    "version": "8.0.20",
-    "hash": "sha256-A6300qL9iP7iuY4wF9QkmOcuvoJFB0H64BAM5oGZF/4="
-  },
   {
     "pname": "Microsoft.Extensions.DependencyInjection",
     "version": "6.0.0",
```

Now when I run `nix build .#project` it no longer reports the error.

So `nuget-to-json ./packages > deps.json` is infact different to `nix-build -A fetch-deps; ./result`

So, for an error message, how about:

```
echo "A package appears more than once in this build." >&2
echo "To solve this, generate deps.json (nugetDeps) with 'nix-build -A fetch-deps'" >&2
```
