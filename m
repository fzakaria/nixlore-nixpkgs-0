From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: r2modman: hide "update available" banner
Date: Thu, 04 Dec 2025 23:48:50 +0000
Message-ID: <467682.c3614763537@nixpkgs.nixlore.dev>
In-Reply-To: <467682@nixpkgs.nixlore.dev>
References: <467682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/467682#issuecomment-3614763537
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like it only gets called in there, for now at least. It might be kind of fragile to patch out the whole function in case the function gets changed, but looks like we could also just do:

```patch
onMounted(async () => {
    router = getCurrentInstance()!.proxy.$router;
    launchParametersModel.value = settings.value.getContext().gameSpecific.launchParameters;
-   isManagerUpdateAvailable();
})
```
so it never gets updated from the default false value. I'm not sure if that's better than the html way though
