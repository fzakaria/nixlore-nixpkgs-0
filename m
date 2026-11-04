From: "Jaculabilis" <Jaculabilis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/immich-public-proxy: add publicBaseUrl option
Date: Wed, 04 Nov 2026 20:02:46 +0000
Message-ID: <582449.c6640776158@nixpkgs.nixlore.dev>
In-Reply-To: <582449@nixpkgs.nixlore.dev>
References: <582449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582449#issuecomment-6640776158
X-GitHub-Login: Jaculabilis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rather curious error from the test on my x86 linux workstation.
```
[51.03s] machine: (finished: must succeed: 
  curl -sf http://localhost:8002/share/f23aLX_hqifhxhhPsugSlC7uW5JRXayPODhxpLDnenICUfqq2uUZoBNvsTH7-ywadjY
, in 0.43 seconds)
[51.03s] cleanup
[51.03s] kill QemuMachine (pid 45)
machine # qemu-system-x86_64: terminating on signal 15 from pid 39 (/nix/store/xahxrjs30p3mw0a42bqg9ikgkiks>
machine # [2026-11-04T19:51:33Z INFO  virtiofsd] Client disconnected, shutting down
machine # [2026-11-04T19:51:33Z INFO  virtiofsd] Client disconnected, shutting down
machine # [2026-11-04T19:51:33Z INFO  virtiofsd] Client disconnected, shutting down
[51.39s] (finished: cleanup, in 0.36 seconds)
Traceback (most recent call last):
  File "/nix/store/6gdzfy0z82xalw4qmiv23z9gs907jmik-nixos-test-driver-1.1/bin/.nixos-test-driver-wrapped", >
    sys.exit(main())
             ~~~~^^
  File "/nix/store/6gdzfy0z82xalw4qmiv23z9gs907jmik-nixos-test-driver-1.1/lib/python3.14/site-packages/test>
    driver.run_tests()
    ~~~~~~~~~~~~~~~~^^
  File "/nix/store/6gdzfy0z82xalw4qmiv23z9gs907jmik-nixos-test-driver-1.1/lib/python3.14/site-packages/test>
    self.test_script()
    ~~~~~~~~~~~~~~~~^^
  File "/nix/store/6gdzfy0z82xalw4qmiv23z9gs907jmik-nixos-test-driver-1.1/lib/python3.14/site-packages/test>
    exec(self.tests, symbols, None)
    ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<string>", line 74, in <module>
AssertionError: <!DOCTYPE html><html lang="en"><head><script>
  const key = 'color-theme';
  let theme = localStorage.getItem(key);
  if (!theme) {
    theme = { value: 'light', system: true };
  } else if (theme === 'dark' || theme === 'light') {
    theme = { value: theme, system: false };
    localStorage.setItem(key, JSON.stringify(theme));
  } else {
    theme = JSON.parse(theme);
  }
  let v = theme.value;
  if (theme.system) {
    v = window.matchMedia('(prefers-color-scheme: dark)').matches ? 'dark' : 'light';
  }
  if (v === 'dark') document.documentElement.classList.add('dark');
  else document.documentElement.classList.remove('dark');
  document.documentElement.dataset.theme = v;
</script><meta name="viewport" content="width=device-width, initial-scale=1.0"/><title>✨ Reproducible Mome>
```
