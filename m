From: "pinage404" <pinage404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden-desktop: fix biometrics
Date: Thu, 18 Dec 2025 22:54:13 +0000
Message-ID: <471821.c3672599056@nixpkgs.nixlore.dev>
In-Reply-To: <471821@nixpkgs.nixlore.dev>
References: <471821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471821#issuecomment-3672599056
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I didn't build the app, it take too much times with my CPU at 100%
> > So, i didn't tested, i am not sure if this will really fix something
> 
> I don't think this will fix anything if you don't even try to build it. Could you at least explain your patch a bit?

Sorry, i didn't explained why i did this change in the PR

All explanations are in this comment to the linked issue https://github.com/NixOS/nixpkgs/issues/371479#issuecomment-3667325694

---

> Unless I’m missing something, the only thing changing in the patch is the context, so this doesn’t do anything (since the patch currently applies).

I don't understand how the current patch could apply with the expected behavior

I was suspecting that the patch was not applied or applied but in the wrong place since the line number are wrong

To be sure that the patch is well applied or not, i just tried to display the patched file, by adding this in the `postPatch`

```sh
    cat apps/desktop/src/key-management/biometrics/os-biometrics-linux.service.ts
    exit 1 # avoid building
```

The patch is correctly applied with this PR, but also on `master`

It appears that even when the line number are wrong (eg `@@ -999999,7 +999999,7 @@`), the patch is correctly applied

I didn't know that the patch could apply even when the content is different

---

This PR is useless, i apologize for wasting your time, sorry for the noise
