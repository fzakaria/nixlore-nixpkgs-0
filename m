From: "mvonbuelow" <mvonbuelow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextpnr: adding prjpeppercorn
Date: Fri, 26 Jun 2026 08:35:52 +0000
Message-ID: <530766.c4807900503@nixpkgs.nixlore.dev>
In-Reply-To: <530766@nixpkgs.nixlore.dev>
References: <530766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530766#issuecomment-4807900503
X-GitHub-Login: mvonbuelow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried out your PR and noticed that `prjpeppercorn` also includes the `gmpack` binary, which is required to generate the final bitstream files for GM devices.

As I’m still fairly new to `nixpkgs`, I’m not entirely sure what the preferred pattern is here. However, since the package would be more or less unusable for GM devices without `gmpack`, I wanted to ask how this is typically handled.

Would it make sense to:

- create a second package that includes all binaries from `prjpeppercorn` and reference that where needed (in my view, only the Python library and delay files are actually required there), or  
- include the GM-specific binaries as part of the `nextpnr` package, or  
- keep them as a separate package altogether?

For reference, this is how ubuntu packaged prjpeppercorn: https://launchpad.net/ubuntu/stonking/+source/prjpeppercorn
