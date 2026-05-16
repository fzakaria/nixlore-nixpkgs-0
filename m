From: "Blui42" <Blui42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/opensnitch: remove IFD
Date: Sat, 16 May 2026 17:53:06 +0000
Message-ID: <521022.c4467672252@nixpkgs.nixlore.dev>
In-Reply-To: <521022@nixpkgs.nixlore.dev>
References: <521022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521022#issuecomment-4467672252
X-GitHub-Login: Blui42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would *prefer* generating a config json via `jq` to merge explicit config done in NixOS config with implicit config pulled from package default.

I don't understand how that's different from what I'm doing? (Line +134)

The reason I needed to remove so many predefined options is because otherwise the config ends up containing things like 

```
Firewall = throw "option ...Firewall was accessed but not defined ...";
```
which then cannot be converted to json by `(pkgs.formats.json { }).generate`.
