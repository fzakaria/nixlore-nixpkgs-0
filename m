From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] watchgha: init at 2.4.2
Date: Fri, 31 Oct 2025 12:57:50 +0000
Message-ID: <453872.r3404158497@nixpkgs.nixlore.dev>
In-Reply-To: <453872@nixpkgs.nixlore.dev>
References: <453872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453872#pullrequestreview-3404158497
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I don't have much to say here, there has been already a lot of nitpicks.

The only remark I would have done is to not re-use the `pname` in `fetchPypi`, beside that, everything seems to LGTM. 

Perhaps adding:

```diff
diff --git i/pkgs/by-name/wa/watchgha/package.nix w/pkgs/by-name/wa/watchgha/package.nix
index 6ba7853f0a9b..7d27c65c221b 100644
--- i/pkgs/by-name/wa/watchgha/package.nix
+++ w/pkgs/by-name/wa/watchgha/package.nix
@@ -30,6 +30,8 @@ python3Packages.buildPythonApplication rec {
     python3Packages.pytestCheckHook
   ];
 
+  pythonImportsCheck = [ "watchgha" ];
+
   meta = {
     description = "Live display of current GitHub action runs";
     mainProgram = "watch_gha_runs";
```

Might be a good idea too.

Reviewed-by: drupol <drupol@users.noreply.github.com>
