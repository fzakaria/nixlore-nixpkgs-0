From: "woeter69" <woeter69@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/tests: Error during cleanup of container-only test
Date: Fri, 04 Dec 2026 11:27:52 +0000
Message-ID: <594099.c7410131919@nixpkgs.nixlore.dev>
In-Reply-To: <594099@nixpkgs.nixlore.dev>
References: <594099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/594099#issuecomment-7410131919
X-GitHub-Login: woeter69
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also reproduced this on `2531bcf87` use the Python test driver, Class attribute `vhost_vsock` is defaulting to None, but no instance attribute is created for container only tests. Well I think instead of checking for SSH backdoor support is enabled or not, we can just guard the cleanup with `if self.vhost_vsock is not None:`. 

Are you or anyone else currently working on the fix?
