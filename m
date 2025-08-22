From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/iso-image: Implement the "Ventoy Compatible" protocol
Date: Fri, 22 Aug 2025 13:32:43 +0000
Message-ID: <435753.r3144513607@nixpkgs.nixlore.dev>
In-Reply-To: <435753@nixpkgs.nixlore.dev>
References: <435753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435753#pullrequestreview-3144513607
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am personally still opposed to this: we have moved increasingly in favour of favouring standard boot protocols and not adding more support for non‐standard ones (e.g., our AArch64 ISOs only support UEFI, and even the standard BIOS support on the x86 ISO and in new installs gives us headaches).

This is a vendor‐specific boot protocol that involves scanning `/dev/mem` and is implemented in no major distribution. We’ve never signalled any official support for Ventoy and it’s well‐known that it often breaks the NixOS ISO. While this is a well‐implemented and well‐integrated method of supporting it, adding explicit support establishes the expectation that we’ll maintain it and constitutes at least partial endorsement of using Ventoy, which [I feel we ought not do](https://github.com/NixOS/nixpkgs/issues/404663). It also means we’ll be on the hook for dealing with any future ways in which Ventoy decides to give us a weird boot environment.

I think the current messaging of “the ISO is designed for direct booting from standard boot protocols and you’re on your own for anything else” is clear and establishes appropriate expectations for users and maintainers. I’d prefer not to work around other projects that want downstreams to implement this kind of hack to work around their own lack of support for standard boot. (e.g., if Ventoy implemented a UEFI driver then I think there would be much less gross things we could do.)

(@ElvishJerricco knows all of this and we’ve talked about it already, but I want to register my objection for the sake of discussion.)
