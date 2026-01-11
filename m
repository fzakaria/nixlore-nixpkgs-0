From: "ikcii" <ikcii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] audiosource: init at 1.4
Date: Sun, 11 Jan 2026 02:47:12 +0000
Message-ID: <473776.c3733856635@nixpkgs.nixlore.dev>
In-Reply-To: <473776@nixpkgs.nixlore.dev>
References: <473776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473776#issuecomment-3733856635
X-GitHub-Login: ikcii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed a syntax error caused by the code report and removed irrelevant checks:
1) The original script doesn't include --version and no output outputs the script version, so the check won't succeed unless I'd implement it by hand here downstream which I don't think makes much sense.
2) Install check outputs 
```
Running phase: installCheckPhase                                                                                                                                                                                                                               
no Makefile or custom installCheckPhase, doing nothing
```
so I removed it due to it being unnecessary.

I'm seeing some lint issue from a check, it's really late here and it was a busy week for em so will sit down to it tomorrow to clean everything up and migrate from sed to a single patch.
