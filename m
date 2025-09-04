From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CI labelling and branch for PRs that rebuild all NixOS tests
Date: Thu, 04 Sep 2025 15:46:43 +0000
Message-ID: <437208.c3254348632@nixpkgs.nixlore.dev>
In-Reply-To: <437208@nixpkgs.nixlore.dev>
References: <437208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437208#issuecomment-3254348632
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> after reading through the conversation, I'm not sure if there's consensus yet on the scope of the branch I'll tentatively call kernel-updates.

I think there is not much disagreement on the *scope* of the branch - that's essentially for all of you, who are involved in this, to decide. Most of what was discussed towards that was for my understanding.

The only thing where I disagree is the *name* of the branch. I still think that `kernel-updates` is superior. That's because `staging-nixos` can easily be mistaken to mean "anything related to NixOS can go in there, even the things with many package rebuilds". That's what `staging` means. Also, while interpreting the word "staging" allows both the `staging` / `staging-next` and the `kernel-updates` workflows - we do have certain semantics associated with this in Nixpkgs. And at least for me, there are still substantial differences between `kernel-updates` and `staging`.

Ultimately, we will want to err on the side of "not accidentally merging wrong changes into `kernel-updates`". With `kernel-updates` it's very unlikely that wrong things are merged into this branch. And everything that is OK to merge there will be hinted at by the respective label, which mentions it in the description.
 
But that's only one opinion. If others agree that `staging-nixos` is a better name, then do that.
