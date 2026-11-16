From: "hekazu" <hekazu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raphael-xiv: 0.28.6 -> 0.29.2
Date: Mon, 16 Nov 2026 23:27:37 +0000
Message-ID: <589181.c6932517587@nixpkgs.nixlore.dev>
In-Reply-To: <589181@nixpkgs.nixlore.dev>
References: <589181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589181#issuecomment-6932517587
X-GitHub-Login: hekazu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @keenanweaver, thank you for the review. I have a couple questions.

I trust `wrapGAppsHook3` to be a better version of the manual `wrapProgram` part, but I feel like I need to ask why moving back from `autoPatchelfHook` to manual `patchelf` invocation is the path to be taken here? If we can use `wrapGAppsHook3` to do the work of the current `postFixup`, wouldn't it make sense to leave out the whole section and use `autoPatchelfHook` instead? This way we shouldn't need to split out `rpathlibs` either, given the automated patching can find the required packages from the `ldd` output and `(native)?buildInputs`.

I'm going to perform the points not related to the point of confusion above now, and see that everything still works as expected.
