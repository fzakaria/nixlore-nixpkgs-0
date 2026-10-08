From: "non-bin" <non-bin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: orca-slicer: crashes on startup
Date: Thu, 08 Oct 2026 02:04:18 +0000
Message-ID: <543013.c6050672207@nixpkgs.nixlore.dev>
In-Reply-To: <543013@nixpkgs.nixlore.dev>
References: <543013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/543013#issuecomment-6050672207
X-GitHub-Login: non-bin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Me too, but I think this is an unrelated issue. I think the original issue was fixed, and this was introduced to `nixos-unstable` around the 1st of October.

There are no log messages relevant to the issue (some things are output, but they happen even when the issue isn't triggered)
Issue confirmed on the lastest unstable commit (https://github.com/NixOS/nixpkgs/commit/cf9005753f893ec27a5835373c4f0ed14299b263), and the latest master commit (4f34c2b10d5a42d19e032bb46f910ac08265b9ad)

## Symptoms

Different things happen depending on if you add a model or have an empty plate, and if you press the tab key to go to the preview, or click the `Slice` button or `Preview` tab with the mouse.

If you click `Slice` or `Preview` the issue always happens, if you press tab on your keyboard the issue only happens sometimes and the rest of the time it is totally fine

When the issue triggers, if there are any models on the plate it will immediately crash. If the plate is empty it will switch tabs but the sidebar will flicker but the plate can be moved freely, adding any models in this state and attempting to slice (even by pressing tab) will trigger a crash.

https://github.com/user-attachments/assets/7be2f44a-8a53-471d-8205-fd6d6065ec6f

## Bisecting
Will update when I've found the culprit

- c59305bab2065cfecc4944690d9eedbb56f3a9fa Bad
- 4975466d324710c576dc11ad614684e6bd8cad8e Good
