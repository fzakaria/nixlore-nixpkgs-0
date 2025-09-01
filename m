From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/frigate: Add preCheckConfig
Date: Mon, 01 Sep 2025 21:42:50 +0000
Message-ID: <433539.c3243291593@nixpkgs.nixlore.dev>
In-Reply-To: <433539@nixpkgs.nixlore.dev>
References: <433539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433539#issuecomment-3243291593
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should nest it like this, if we accepted this:

```nix
  services.frigate.checkConfig = {
    enable = true;
    preCheck = ''
      export FOO=bar
    '';
  };
