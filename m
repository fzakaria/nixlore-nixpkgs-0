From: "Lunkentuss" <Lunkentuss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tfctl: init at 0.16.5
Date: Wed, 08 Oct 2025 20:21:38 +0000
Message-ID: <447549.c3383094563@nixpkgs.nixlore.dev>
In-Reply-To: <447549@nixpkgs.nixlore.dev>
References: <447549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447549#issuecomment-3383094563
X-GitHub-Login: Lunkentuss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have added a patchPhase in order to patch the execution of kubectl:

```nix
patchPhase = ''
  substituteInPlace tfctl/break_glass.go \
    --replace-fail 'exec.Command("kubectl"' 'exec.Command("${lib.getExe kubectl}"'
  '';
```
