From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-pam: enable tests
Date: Tue, 24 Nov 2026 13:45:53 +0000
Message-ID: <592215.c7133301741@nixpkgs.nixlore.dev>
In-Reply-To: <592215@nixpkgs.nixlore.dev>
References: <592215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592215#issuecomment-7133301741
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, i did some digging. Most of the failing checks seem to fail because this check fails: https://github.com/linux-pam/linux-pam/blob/592b6cbf49fb34bcc033fecafeaed50bd6ed4817/libpam/pam_handlers.c#L466-L474
These expect something in /etc, which we can't have in the build sandbox
