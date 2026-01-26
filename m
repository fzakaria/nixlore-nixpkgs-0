From: "colonelpanic8" <colonelpanic8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-sync-rs: init at 0.3.1
Date: Mon, 26 Jan 2026 04:53:57 +0000
Message-ID: <434160.c3797896373@nixpkgs.nixlore.dev>
In-Reply-To: <434160@nixpkgs.nixlore.dev>
References: <434160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434160#issuecomment-3797896373
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `continuous_changes_starve_debounce` test fails on Darwin because it relies on Linux file watching semantics (inotify). On macOS, file system event notification works differently (FSEvents/kqueue), which causes timing issues in the test. 

I've added `checkFlags` to skip this integration test on Darwin:

```nix
checkFlags = lib.optionals stdenv.isDarwin [
  # Integration test relies on Linux file watching semantics
  "--skip=continuous_changes_starve_debounce"
];
```

Also bumped to v0.3.1.
