From: "EnovaMaker" <EnovaMaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/programs.proxychains: fix assertion logic
Date: Mon, 31 Aug 2026 17:11:35 +0000
Message-ID: <558448.c5481799272@nixpkgs.nixlore.dev>
In-Reply-To: <558448@nixpkgs.nixlore.dev>
References: <558448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558448#issuecomment-5481799272
X-GitHub-Login: EnovaMaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

  Reviewed by reading `nixos/modules/programs/proxychains.nix` and the option definitions. I did not build: the change is to an eval-time assertion, so a
  build would exercise nothing the reasoning below doesn't already cover.

  The fix looks right, and the old condition was worse than "slightly off":

  ```nix
  assertion = cfg.chain.type != "random" && cfg.chain.length == null;
  ```

  With the defaults (`type = "strict"`, `length = null`) that is `true && true`, so nothing ever fired and the bug stayed invisible. But the configuration
  the message itself describes as the valid one fails:

  ```nix
  chain.type = "random";
  chain.length = 5;      # -> false && false -> assertion fails
  ```

  So `chain.type = "random"` was unusable — with or without `length` — while the assertion complained about `length`. `length == null || type == "random"`
  is the literal reading of the message text, and permits exactly the intended combinations.

  question (non-blocking): the message says `length` "only makes sense with" `type = "random"`, and the new condition also allows `type = "random"` with
  `length = null`. I read that as intentional — proxychains has its own default chain length — but flagging it in case the intent was to require both
  together.

  Disclosure: this comment was drafted with LLM assistance (Claude, via Claude Code). I read the module and the option definitions myself and the reasoning
  above is mine.
