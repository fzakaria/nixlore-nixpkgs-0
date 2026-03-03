From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking] Nixpkgs manual browser performance
Date: Tue, 03 Mar 2026 08:32:35 +0000
Message-ID: <495817.c3989492512@nixpkgs.nixlore.dev>
In-Reply-To: <495817@nixpkgs.nixlore.dev>
References: <495817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/495817#issuecomment-3989492512
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a closer look with the browser dev tools to get a better feeling for where the time is going. From what I can tell, AnchorJS is the main culprit. It runs for roughly 4 seconds, which is a pretty big chunk of the total load time. In comparison, highlight.js is surprisingly fast and only takes about 200 ms.

If we plan to keep Roboto, adding a preload link and defining proper fallback font metrics, like you suggested, seems like a sensible step. Switching from TTF to a more modern format such as WOFF2 should also be a fairly easy improvement.
