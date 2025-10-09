From: "Daviey" <Daviey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xss-lock: fix build with cmake 4
Date: Thu, 09 Oct 2025 13:42:42 +0000
Message-ID: <450286.c3385952724@nixpkgs.nixlore.dev>
In-Reply-To: <450286@nixpkgs.nixlore.dev>
References: <450286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450286#issuecomment-3385952724
X-GitHub-Login: Daviey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated to replace the postPatch workaround from #449882 with a proper patch file. The patch approach is better because when the fix is merged upstream and we update the version, the patch will fail to apply, giving us a clear signal to remove it. With postPatch, the substitution would continue to work silently even after upstream fixes it, causing us to carry unnecessary delta forever.
