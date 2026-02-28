From: "2hexed" <2hexed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/brave: system-wide brave module/options
Date: Sat, 28 Feb 2026 10:06:12 +0000
Message-ID: <469315.c3976780925@nixpkgs.nixlore.dev>
In-Reply-To: <469315@nixpkgs.nixlore.dev>
References: <469315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469315#issuecomment-3976780925
X-GitHub-Login: 2hexed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If i add your module to my system, and I configure `programs.brave.homepageLocation` or `programs.chromium.homepageLocation`, the setting will get applied to brave. However if i configure _BOTH_ of those options at the same time, nothing gets applied. Both modules write their payload into the same json file, making it an invalid json file.

They shouldn't write to the same json file I'm using a different directory for each but I get the complexity and confusion here, I think we should encourage people to use `programs.*.policies` for these policy related variables instead of us having these hard-coded top-level helpers. This way it will be easier to manage and use these vendor-specific policy variables.
