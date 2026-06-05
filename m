From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking] Nixpkgs manual browser performance
Date: Fri, 05 Jun 2026 08:15:06 +0000
Message-ID: <495817.c4629522858@nixpkgs.nixlore.dev>
In-Reply-To: <495817@nixpkgs.nixlore.dev>
References: <495817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/495817#issuecomment-4629522858
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is more of a symptom than the cause. Splitting the manual in prerendered pages with little js for interactivity (where needed). Running the Firefox profiler showed that a very big chunk is just the layout computation.

I also notice when scrolling down - the incredibly long - manuals content loads slowly and gradually. The biggest leverage is currently to focus on scroll length. I saw you wrote up a couple of quick wins on the js-side. But to improve this problem from an architectural point would you be open for helping us with the page-splitting, which is a much bigger lever currently that also solves content discoverability.

nixos manual:
document.documentElement.scrollHeight
451_723

nixos option appendix:
document.documentElement.scrollHeight
9_615_242

nixpkgs manual:
document.documentElement.scrollHeight
916_826

For performance improvements i think the biggest levers are

- reduce scroll length (biggest leverage)
- use web-framework with static rendering (minor, currently)

Browsers are not built to render a 10 million pixel (long) layout. The browser has to build a layout tree, compute positions, paint layers, and composite and it has to repeatedly do so on every scroll / resize.

Apart from the performance problems, content is in discoverable and scrolling repeatedly killed my own browser, which doesn't help either.
