From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/boot: add options to configure stage 1 and stage 2 boot greetings
Date: Sat, 29 Nov 2025 00:02:08 +0000
Message-ID: <464685.r3520221027@nixpkgs.nixlore.dev>
In-Reply-To: <464685@nixpkgs.nixlore.dev>
References: <464685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464685#pullrequestreview-3520221027
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice idea, I like this!

> Bad photo, but seems it breaks formatting? But only for the Stage 1 message. so that's weird.

The original `info` line includes non-printable ESC characters which you probably didn't copy correctly, you can see them if you open it in e.g. neovim:

https://github.com/user-attachments/assets/393d327a-1950-42d7-9cc1-606359fd733d

This should definitely be documented, or maybe it'd make more sense to leave the colors hardcoded and only expose the text part of the message in the option.

Mostly LGTM, but it needs to [target `staging`](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#rebasing-between-branches-ie-from-master-to-staging) since it rebuilds all tests according to the CI. The PR title & commit also should be changed to something like `nixos/boot: make boot messages configurable`.
