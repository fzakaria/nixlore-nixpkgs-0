From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking]: Deprecate the NixOS activation script
Date: Thu, 08 Jan 2026 22:51:09 +0000
Message-ID: <475305.c3726226814@nixpkgs.nixlore.dev>
In-Reply-To: <475305@nixpkgs.nixlore.dev>
References: <475305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475305#issuecomment-3726226814
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is important to note that the activation scripts are also used in `nixos-install` and `nixos-enter`. We need to ensure we do not break these use-cases.

IMO, however, I don't think they should necessarily even call the activation script at all. For example, none of the stuff done in the `activate()` function of nixos-init should be done when calling `nixos-enter`. Similarly, I don't think we need to create users in the chroot when we call nixos-install. Only the first user which is prompted should be created. All the other users should then be created by Userborn later on.
