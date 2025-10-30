From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: davinci-resolve: segfaulting
Date: Thu, 30 Oct 2025 19:05:30 +0000
Message-ID: <448456.c3469650460@nixpkgs.nixlore.dev>
In-Reply-To: <448456@nixpkgs.nixlore.dev>
References: <448456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/448456#issuecomment-3469650460
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not clear to me if there's something more to investigate with the recent rocmPackages clean-up or whether it's a mesa change that seems to be the problem.

I had a go at debugging the hung resolve process and didn't get anywhere useful. >200 threads, no symbols, could figure out the UI thread was waiting on a mutex held by another thread that was waiting on a condvar and then no idea where that was stuck.
