From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lego: 4.27.0 -> 4.29.0
Date: Thu, 20 Nov 2025 15:25:30 +0000
Message-ID: <459026.c3558654432@nixpkgs.nixlore.dev>
In-Reply-To: <459026@nixpkgs.nixlore.dev>
References: <459026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459026#issuecomment-3558654432
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The nixos vm test segfaults

```
builtin # [  110.463358] acme-order-renew-builtin.example.test-start[3221]: Waiting to acquire lock in /run/acme/
builtin # [  110.482803] acme-order-renew-builtin.example.test-start[3221]: + set -euo pipefail
builtin # [  110.484251] acme-order-renew-builtin.example.test-start[3221]: + echo ee29be4d0b31ac5e9adf
builtin # [  110.485894] acme-order-renew-builtin.example.test-start[3221]: + cmp -s domainhash.txt certificates/domainhash.txt
builtin # [  110.494705] acme-order-renew-builtin.example.test-start[3221]: + lego --accept-tos --path . --email hostmaster@example.test --http --http.port :80 --key-type ec256 -d builtin.example.test run
builtin # [  110.521431] acme-order-renew-builtin.example.test-start[3229]: 2025/11/06 07:46:48 No key found for account hostmaster@example.test. Generating a P256 key.
builtin # [  110.524377] acme-order-renew-builtin.example.test-start[3229]: 2025/11/06 07:46:48 Saved key to accounts/acme-v02.api.letsencrypt.org/hostmaster@example.test/keys/hostmaster@example.test.key
builtin # [  110.550434] acme-order-renew-builtin.example.test-start[3229]: panic: runtime error: invalid memory address or nil pointer dereference
builtin # [  110.552961] acme-order-renew-builtin.example.test-start[3229]: [signal SIGSEGV: segmentation violation code=0x1 addr=0x10 pc=0x20ffe34]
builtin # [  110.556086] acme-order-renew-builtin.example.test-start[3229]: goroutine 1 [running]:
builtin # [  110.558253] acme-order-renew-builtin.example.test-start[3229]: github.com/go-acme/lego/v4/cmd.checkRetry({0x2e8fd40?, 0x41bef00?}, 0x0, {0x2e64560?, 0xc0003d8030?})
builtin # [  110.561284] acme-order-renew-builtin.example.test-start[3229]:     github.com/go-acme/lego/v4/cmd/setup.go:183 +0x54
builtin # [  110.564059] acme-order-renew-builtin.example.test-start[3229]: github.com/hashicorp/go-retryablehttp.(*Client).Do(0xc00035ef80, 0xc0003a83d8)
builtin # [  110.566289] acme-order-renew-builtin.example.test-start[3229]:     github.com/hashicorp/go-retryablehttp@v0.7.8/client.go:722 +0x2f5
builtin # [  110.568521] acme-order-renew-builtin.example.test-start[3229]: github.com/hashicorp/go-retryablehttp.(*RoundTripper).RoundTrip(0xc0003a83a8, 0xc0003a68c0?)
builtin # [  110.570861] acme-order-renew-builtin.example.test-start[3229]:     github.com/hashicorp/go-retryablehttp@v0.7.8/roundtripper.go:47 +0x6a
builtin # [  110.573533] acme-order-renew-builtin.example.test-start[3229]: github.com/go-acme/lego/v4/acme/api/internal/sender.(*httpsOnly).RoundTrip(0x419efe0?, 0x2e647e0?)
builtin # [  110.576342] acme-order-renew-builtin.example.test-start[3229]:     github.com/go-acme/lego/v4/acme/api/internal/sender/sender.go:180 +0x82
builtin # [  110.579425] acme-order-renew-builtin.example.test-start[3229]: net/http.send(0xc0003a68c0, {0x2e647e0, 0xc0003ffbe0}, {0x1?, 0x5f4166?, 0x0?})
builtin # [  110.581632] acme-order-renew-builtin.example.test-start[3229]:     net/http/client.go:259 +0x5e2
builtin # [  110.584719] acme-order-renew-builtin.example.test-start[3229]: net/http.(*Client).send(0xc0003d9260, 0xc0003a68c0, {0x0?, 0xc0001def00?, 0x0?})
builtin # [  110.588829] acme-order-renew-builtin.example.test-start[3229]:     net/http/client.go:180 +0x91
builtin # [  110.590739] acme-order-renew-builtin.example.test-start[3229]: net/http.(*Client).do(0xc0003d9260, 0xc0003a68c0)
builtin # [  110.594090] acme-order-renew-builtin.example.test-start[3229]:     net/http/client.go:729 +0x9c9
builtin # [  110.595863] acme-order-renew-builtin.example.test-start[3229]: net/http.(*Client).Do(...)
builtin # [  110.598233] acme-order-renew-builtin.example.test-start[3229]:     net/http/client.go:587
builtin # [  110.599836] acme-order-renew-builtin.example.test-start[3229]: github.com/go-acme/lego/v4/acme/api/internal/sender.(*Doer).do(0x0?, 0xc0003a68c0, {0x22d7de0, 0xc0003ada40})
builtin # [  110.602547] acme-order-renew-builtin.example.test-start[3229]:     github.com/go-acme/lego/v4/acme/api/internal/sender/sender.go:90 +0x58
builtin # [  110.604688] acme-order-renew-builtin.example.test-start[3229]: github.com/go-acme/lego/v4/acme/api/internal/sender.(*Doer).Get(0xc0003a83c0, {0x2ac87d9?, 0xc0001df228?}, {0x22d7de0, 0xc0003ada40})
builtin # [  110.608422] acme-order-renew-builtin.example.test-start[3229]:     github.com/go-acme/lego/v4/acme/api/internal/sender/sender.go:46 +0x77
builtin # [  110.611388] acme-order-renew-builtin.example.test-start[3229]: github.com/go-acme/lego/v4/acme/api.getDirectory(0xc0003a83c0, {0x2ac87d9, 0x2e})
builtin # [  110.613729] acme-order-renew-builtin.example.test-start[3229]:     github.com/go-acme/lego/v4/acme/api/api.go:151 +0x8b
builtin # [  110.615767] acme-order-renew-builtin.example.test-start[3229]: github.com/go-acme/lego/v4/acme/api.New(0xc0003d9260, {0xc000404451, 0xf}, {0x2ac87d9, 0x2e}, {0x0, 0x0}, {0x289e580, 0xc0003d8ff0})
builtin # [  110.619530] acme-order-renew-builtin.example.test-start[3229]:     github.com/go-acme/lego/v4/acme/api/api.go:41 +0x1a8
builtin # [  110.623787] acme-order-renew-builtin.example.test-start[3229]: github.com/go-acme/lego/v4/lego.NewClient(0xc0001df6f8)
builtin # [  110.625790] acme-order-renew-builtin.example.test-start[3229]:     github.com/go-acme/lego/v4/lego/client.go:48 +0xe5
builtin # [  110.629266] acme-order-renew-builtin.example.test-start[3229]: github.com/go-acme/lego/v4/cmd.newClient(0xc0003e8900, {0x2e8cd68, 0xc0003d91d0}, {0x2a3d93b, 0x4})
builtin # [  110.632502] acme-order-renew-builtin.example.test-start[3229]:     github.com/go-acme/lego/v4/cmd/setup.go:86 +0x3f5
builtin # [  110.635562] acme-order-renew-builtin.example.test-start[3229]: github.com/go-acme/lego/v4/cmd.setupClient(0xc0003e8900, 0xc0003ed680?, {0x2a3d93b?, 0x41bef00?})
builtin # [  110.637956] acme-order-renew-builtin.example.test-start[3229]:     github.com/go-acme/lego/v4/cmd/setup.go:28 +0x2d
builtin # [  110.639890] acme-order-renew-builtin.example.test-start[3229]: github.com/go-acme/lego/v4/cmd.run(0xc0003e8900)
builtin # the following new units were started: renew-triggered.target
builtin # warning: the following units failed: acme-order-renew-builtin.example.test.service
builtin # [  110.644439] acme-order-renew-builtin.example.test-start[3229]:     github.com/go-acme/lego/v4/cmd/cmd_run.go:117 +0x65
builtin # [  110.646390] acme-order-renew-builtin.example.test-start[3229]: github.com/urfave/cli/v2.(*Command).Run(0xc000150b00, 0xc0003e8900, {0xc0003fef70, 0x1, 0x1})
builtin # [  110.649186] acme-order-renew-builtin.example.test-start[3229]:     github.com/urfave/cli/v2@v2.27.7/command.go:276 +0x7c2
builtin # [  110.651720] acme-order-renew-builtin.example.test-start[3229]: github.com/urfave/cli/v2.(*Command).Run(0xc000151340, 0xc00039db00, {0xc0000001c0, 0xe, 0xe})
builtin # [  110.654945] acme-order-renew-builtin.example.test-start[3229]:     github.com/urfave/cli/v2@v2.27.7/command.go:269 +0xa30
builtin # [  110.657318] acme-order-renew-builtin.example.test-start[3229]: github.com/urfave/cli/v2.(*App).RunContext(0xc000178e00, {0x2e8fd40, 0x41bef00}, {0xc0000001c0, 0xe, 0xe})
builtin # [  110.660232] acme-order-renew-builtin.example.test-start[3229]:     github.com/urfave/cli/v2@v2.27.7/app.go:333 +0x5a5
builtin # [  110.662395] acme-order-renew-builtin.example.test-start[3229]: github.com/urfave/cli/v2.(*App).Run(...)
builtin # [  110.664603] acme-order-renew-builtin.example.test-start[3229]:     github.com/urfave/cli/v2@v2.27.7/app.go:307
builtin # [  110.667246] acme-order-renew-builtin.example.test-start[3229]: main.main()
builtin # [  110.669259] acme-order-renew-builtin.example.test-start[3229]:     github.com/go-acme/lego/v4/cmd/lego/main.go:41 +0x1df
builtin # [  110.672223] systemd[1]: acme-order-renew-builtin.example.test.service: Main process exited, code=exited, status=10/n/a
builtin # [  110.675270] acme-order-renew-builtin.example.test-start[3221]: + echo Failed to fetch certificates. This may mean your DNS records are set up incorrectly. Self-signed certs are in place and dependant services will still start.
builtin # [  110.679246] acme-order-renew-builtin.example.test-start[3221]: Failed to fetch certificates. This may mean your DNS records are set up incorrectly. Self-signed certs are in place and dependant services will still start.
builtin # [  110.683023] acme-order-renew-builtin.example.test-start[3221]: + exit 10
builtin # [  110.684935] systemd[1]: acme-order-renew-builtin.example.test.service: Failed with result 'exit-code'.
builtin # [  110.687691] systemd[1]: Failed to start Order (and renew) ACME certificate for builtin.example.test.
builtin # [  110.689812] systemd[1]: Reached target renew-triggered.target.
builtin # [  110.832990] nixos[3054]: switching to system configuration /nix/store/8nqb8yaa57snwq1wzggiqkaxkvdsrs24-nixos-system-builtin-test failed (status 4)
```
