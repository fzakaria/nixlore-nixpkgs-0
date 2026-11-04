From: "parkuman" <parkuman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/immich-public-proxy: add publicBaseUrl option
Date: Wed, 04 Nov 2026 20:08:23 +0000
Message-ID: <582449.c6640896235@nixpkgs.nixlore.dev>
In-Reply-To: <582449@nixpkgs.nixlore.dev>
References: <582449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582449#issuecomment-6640896235
X-GitHub-Login: parkuman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ah, it's the new assert on L119. And indeed there does not seem to be an og:image tag in there, looking at the full error:
>
> ```
> error: Cannot build '/nix/store/2vmlxzwaffcnhvb0m1w52iwl1f2bvhbs-vm-test-run-immich-public-proxy.drv'.
>        Reason: builder failed with exit code 1.
>        Output paths:
>          /nix/store/lfjzrcars2qmsavr0d0607jxjqa4x8pf-vm-test-run-immich-public-proxy
>        Last 25 log lines:
>        >     self.test_script()
>        >     ~~~~~~~~~~~~~~~~^^
>        >   File "/nix/store/6gdzfy0z82xalw4qmiv23z9gs907jmik-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/driver.py", line 400, in test_script
>        >     exec(self.tests, symbols, None)
>        >     ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^
>        >   File "<string>", line 74, in <module>
>        > AssertionError: <!DOCTYPE html><html lang="en"><head><script>
>        >   const key = 'color-theme';
>        >   let theme = localStorage.getItem(key);
>        >   if (!theme) {
>        >     theme = { value: 'light', system: true };
>        >   } else if (theme === 'dark' || theme === 'light') {
>        >     theme = { value: theme, system: false };
>        >     localStorage.setItem(key, JSON.stringify(theme));
>        >   } else {
>        >     theme = JSON.parse(theme);
>        >   }
>        >   let v = theme.value;
>        >   if (theme.system) {
>        >     v = window.matchMedia('(prefers-color-scheme: dark)').matches ? 'dark' : 'light';
>        >   }
>        >   if (v === 'dark') document.documentElement.classList.add('dark');
>        >   else document.documentElement.classList.remove('dark');
>        >   document.documentElement.dataset.theme = v;
>        > </script><meta name="viewport" content="width=device-width, initial-scale=1.0"/><title>✨ Reproducible Moments ✨</title><meta property="og:title" content="✨ Reproducible Moments ✨"/><meta name="twitter:title" content="✨ Reproducible Moments ✨"/><link rel="icon" href="/share/static/favicon.ico" type="image/x-icon"/><link type="text/css" rel="stylesheet" href="/share/static/4.1.2/theme.css"/><link type="text/css" rel="stylesheet" href="/share/static/4.1.2/style.css"/><link type="text/css" rel="stylesheet" href="/share/static/photoswipe/photoswipe.css"/><link type="text/css" rel="stylesheet" href="/share/static/4.1.2/photoswipe-overrides.css"/></head><body><header id="header"><div class="header-text"><h1>✨ Reproducible Moments ✨</h1><p class="subtitle">0 items</p></div><div class="header-actions"><a id="upload-link" class="header-action" href="/upload/share/R2Z9ZVR2hTZAaVDbXKS-AVNVFvs-OrrBlbMxNb3suAppPcIFs-r5j3iZgyB6_iKi2r0" title="Add photos" aria-label="Add photos" hidden data-healthcheck="/upload/healthcheck"><svg viewBox="0 0 24 24" aria-hidden="true"><path fill="currentColor" d="M7 19L12 14L13.88 15.88C13.33 16.79 13 17.86 13 19H7M10 10.5C10 9.67 9.33 9 8.5 9S7 9.67 7 10.5 7.67 12 8.5 12 10 11.33 10 10.5M13.09 20H6V4H13V9H18V13.09C18.33 13.04 18.66 13 19 13C19.34 13 19.67 13.04 20 13.09V8L14 2H6C4.89 2 4 2.9 4 4V20C4 21.11 4.89 22 6 22H13.81C13.46 21.39 13.21 20.72 13.09 20M18 15V18H15V20H18V23H20V20H23V18H20V15H18Z"></path></svg></a></div></header><div id="gallery"></div><script type="application/json" id="ipp-init">{"items":[],"lightboxConfig":{"showDownload":false,"showArrows":true,"mobileArrows":false,"autoPlayVideos":false,"options":{}},"metadataConfig":{"descriptionInCaption":false,"descriptionInSidebar":false,"sidebarHasContent":false,"locationWebLink":true},"groupByDate":false}</script><script type="module" src="/share/static/4.1.2/js/client/init.js"></script></body></html>
>        For full logs, run:
>          nix log /nix/store/2vmlxzwaffcnhvb0m1w52iwl1f2bvhbs-vm-test-run-immich-public-proxy.drv
> ```
Ah gotcha let me take a look!
