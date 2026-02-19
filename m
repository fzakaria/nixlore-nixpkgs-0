From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sonar/radarr: fix darwin sandbox build
Date: Thu, 19 Feb 2026 16:51:36 +0000
Message-ID: <491217.c3928490248@nixpkgs.nixlore.dev>
In-Reply-To: <491217@nixpkgs.nixlore.dev>
References: <491217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491217#issuecomment-3928490248
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
2026-02-19 15:18:06.996 E  kernel[0:31e45d] (Sandbox) Sandbox: dotnet(55019) deny(1) network-bind /private/tmp/nix-shell.mxSzhd/dotnet-diagnostic-55019-1771514286-socket
```

This is interesting, but likely unrelated.  Why are unix sockets being denied?  That seems like it would break a lot of things.

```
2026-02-19 15:18:07.037 E  kernel[0:31e45d] (Sandbox) Sandbox: dotnet(55019) deny(1) network-outbound remote:*:60739
```

This is likely the culprit.  Unfortunately the log sandboxing system doesn't deal with addresses other than local/remote */localhost.  It looks like a randomly assigned port, so I assume it would have different values per-run?

Perhaps you could find out more about what it's doing with tcpdump?
