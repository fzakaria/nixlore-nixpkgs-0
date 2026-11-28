From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS fails to boot
Date: Sat, 28 Nov 2026 19:10:01 +0000
Message-ID: <578910.c7244339331@nixpkgs.nixlore.dev>
In-Reply-To: <578910@nixpkgs.nixlore.dev>
References: <578910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/578910#issuecomment-7244339331
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We don't support lockdown yet. The fact that systems used to successfully boot with it enabled was a strange coincidence; lockdown did not actually *work* in those configurations, because it did not actually enforce module signatures as would have been intended. The new behavior just exposes this lack of functionality by failing to boot. I think this is good behavior. If users enable a security feature and that feature is unable to function, it's more important for that user to find out that they aren't getting the security feature they thought they were than it is for their system to "successfully" boot with an unknowingly non-functioning security feature. So I think this is correct behavior and there's no bug here.
