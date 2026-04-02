From: "wishstudio" <wishstudio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssh-tpm-agent: keyutils (fixes #505869)
Date: Thu, 02 Apr 2026 08:53:54 +0000
Message-ID: <505874.c4175724600@nixpkgs.nixlore.dev>
In-Reply-To: <505874@nixpkgs.nixlore.dev>
References: <505874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505874#issuecomment-4175724600
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think Copilot is correct here. This won't work. The `buildInput` attribute, as the name suggests, only specifies build dependencies. nix automatically figures out runtime dependencies by searching for store paths in the build result.

You can use the following command to check the dependency of a package.
```
nix-store --query --references <nix store path>
```
The result I got for this PR:
```
[nix-shell:~/.cache/nixpkgs-review/pr-505874/logs]$ nix-store --query --references /nix/store/9g835hzhhb09fv4w11m1lhypb918pjba-ssh-tpm-agent-0.8.0
/nix/store/2ly61i1c0ipwq73w2102lr6px5mlfsjb-iana-etc-20251215
/nix/store/a6kd5v5x97jnyyzbmiild0m1ikn5yfmg-mailcap-2.1.54
/nix/store/jms7zxzm7w1whczwny5m3gkgdjghmi2r-glibc-2.42-51
/nix/store/bga5xf95jaypy385hvxm4h3yxl3m1566-openssl-3.6.1
/nix/store/h15ranlgwagilr6ajd7ich6d896kf9zd-tzdata-2026a
```
You can read this [nixpills article](https://nixos.org/guides/nix-pills/09-automatic-runtime-dependencies.html) for more information.
