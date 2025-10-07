From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: postgresql_18
Date: Tue, 07 Oct 2025 09:52:32 +0000
Message-ID: <449263.c3376063645@nixpkgs.nixlore.dev>
In-Reply-To: <449263@nixpkgs.nixlore.dev>
References: <449263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449263#issuecomment-3376063645
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The log contains:

```
not ok 2     - pg_buffercache_numa                       120 ms
```

This looks like it's potentially a NUMA specific thing. You should look at running the build with `--keep-failed` and then digging out the right log file for that test, seeing what the actual error message is.

Also it would be important to get more information about your system's CPU(s) and everything NUMA related.
