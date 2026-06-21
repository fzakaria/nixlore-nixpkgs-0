From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: Write all pam.d config in a single derivation
Date: Sun, 21 Jun 2026 18:15:43 +0000
Message-ID: <525102.c4762865686@nixpkgs.nixlore.dev>
In-Reply-To: <525102@nixpkgs.nixlore.dev>
References: <525102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525102#issuecomment-4762865686
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What evidence do we have that using `environment.etc` for PAM is causing a significant performance problem? This change reduces readability and adds complexity to an already complex module, so I think it should be well justified.

Profiling NixOS evaluation on my system, the PAM module accounts for 6.4% of eval time. These kinds of savings can be very impactful.
https://github.com/user-attachments/assets/8386536f-f7b4-4114-8382-e9227a9a41c7
