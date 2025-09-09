From: "kpbaks" <kpbaks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glim: init at 0.2.1
Date: Tue, 09 Sep 2025 20:38:17 +0000
Message-ID: <439631.c3272193610@nixpkgs.nixlore.dev>
In-Reply-To: <439631@nixpkgs.nixlore.dev>
References: <439631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439631#issuecomment-3272193610
X-GitHub-Login: kpbaks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error "Lazy instance has previously been poisoned" is from the [`Lazy`](https://docs.rs/once_cell/latest/once_cell/sync/struct.Lazy.html) type in the `once_cell` being used to lazy initialize and share access to the `Theme` type ... I think.

https://github.com/junkdog/glim/blob/cd53dae9985c16c49172ad0583fc2e4e2fe223dc/src/theme.rs#L139-L142

Why it enters this `panic!` on `aarch64-darwin` is unclear to me.
