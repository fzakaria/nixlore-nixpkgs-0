From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rebuilderd: 0.25.0 -> 0.27.0
Date: Tue, 26 May 2026 21:01:19 +0000
Message-ID: <515100.r4367454416@nixpkgs.nixlore.dev>
In-Reply-To: <515100@nixpkgs.nixlore.dev>
References: <515100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515100#pullrequestreview-4367454416
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://github.com/kpcyrd/rebuilderd/releases/tag/v0.26.0
diff: https://github.com/kpcyrd/rebuilderd/compare/v0.25.0...v0.26.0

Overall LGTM. Tested a few things here and there on `x86_64-linux`. Might be good to mention the changes somewhere since they are pretty major and somewhat breaking according to the changelog? 
The tests currently fail on `darwin`. Adding something similar to this will resolve the issue.

 ```nix
__darwinAllowLocalNetworking = true;

# Already resolved on main with https://github.com/kpcyrd/rebuilderd/commit/e94aaa780693a4832a6a553ab549b77638dde89f
postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
  substituteInPlace tests/src/args.rs \
    --replace-fail '127.0.0.200' 127.0.0.1'
'';
```
