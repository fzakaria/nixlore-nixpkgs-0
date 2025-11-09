From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: fix infinite recursion
Date: Sun, 09 Nov 2025 17:26:44 +0000
Message-ID: <460035.c3508548294@nixpkgs.nixlore.dev>
In-Reply-To: <460035@nixpkgs.nixlore.dev>
References: <460035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460035#issuecomment-3508548294
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, this is a weird one!
I guess the test doesn't break because it explicitly sets `security.pam.services.systemd-run0 = { ... };`, so the evaluator doesn't need to check the systemd package version. And other people are either not running lastlog, or also setting the run0 pam service unconditionally and explicitly. That trace does make some sense. I am still surprised you are the first one to report this, but oh well!
