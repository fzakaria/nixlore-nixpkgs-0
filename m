From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: netdata: no local dashboard
Date: Wed, 03 Jun 2026 21:17:02 +0000
Message-ID: <527521.c4616790657@nixpkgs.nixlore.dev>
In-Reply-To: <527521@nixpkgs.nixlore.dev>
References: <527521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/527521#issuecomment-4616790657
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

The main issue is that the dashboard assets are distributed under a non-free license. As a result, builds that include the dashboard cannot be built or cached by Hydra.

This is why nixpkgs provides two variants, one containing only the free components, and another with the dashboard enabled. If you want to use the dashboard (whether locally or through Netdata Cloud), you'll need to build the package yourself, since the dashboard assets cannot be substituted from Hydra.

Because the local dashboard and the Cloud UI are built from the same dashboard bundle, there is currently no practical distinction between enabling the local frontend and enabling the Cloud UI from a packaging perspective.

For additional background, see Netdata's announcement about the dashboard licensing changes:

https://www.netdata.cloud/blog/important-changes-to-the-netdata-agent-dashboard
