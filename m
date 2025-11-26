From: "ginkogruen" <ginkogruen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coredns: removed outdated test patch for darwin
Date: Wed, 26 Nov 2025 21:07:38 +0000
Message-ID: <465355.c3583218986@nixpkgs.nixlore.dev>
In-Reply-To: <465355@nixpkgs.nixlore.dev>
References: <465355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465355#issuecomment-3583218986
X-GitHub-Login: ginkogruen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I accidentally built with `sandbox = false`. With `sandbox = true` I get a failing test:

```
coredns> ok     github.com/coredns/coredns/plugin/metrics/vars  0.269s
coredns> ok     github.com/coredns/coredns/plugin/minimal       0.312s
coredns> ok     github.com/coredns/coredns/plugin/multisocket   0.308s
coredns> --- FAIL: TestNomad (0.00s)
coredns>     nomad_test.go:134: Failed to create Nomad client: fork/exec /usr/bin/security: operation not permitted
coredns> --- FAIL: TestSetupNomad (0.00s)
coredns>     --- FAIL: TestSetupNomad/valid_config_default_ttl (0.00s)
coredns>         setup_test.go:95: Test valid_config_default_ttl: expected no error but got: plugin/nomad: fork/exec /usr/bin/security: operation not permitted
coredns>     --- FAIL: TestSetupNomad/valid_config_custom_ttl (0.00s)
coredns>         setup_test.go:95: Test valid_config_custom_ttl: expected no error but got: plugin/nomad: fork/exec /usr/bin/security: operation not permitted
coredns>     --- FAIL: TestSetupNomad/multiple_addresses (0.00s)
coredns>         setup_test.go:95: Test multiple_addresses: expected no error but got: plugin/nomad: fork/exec /usr/bin/security: operation not permitted
coredns> FAIL
coredns> FAIL   github.com/coredns/coredns/plugin/nomad 0.333s
coredns> FAIL
error: builder for '/nix/store/4cihknmisy1rdrkvqkzkv5k3s3f1jjzr-coredns-1.13.1.drv' failed with exit code 1;
       last 25 log lines:
       > ok      github.com/coredns/coredns/plugin/health        1.535s
       > ok      github.com/coredns/coredns/plugin/hosts 0.319s
       > ok      github.com/coredns/coredns/plugin/k8s_external  0.572s
       > ok      github.com/coredns/coredns/plugin/kubernetes    0.697s
       > ok      github.com/coredns/coredns/plugin/loadbalance   0.338s
       > ok      github.com/coredns/coredns/plugin/local 0.337s
       > ok      github.com/coredns/coredns/plugin/log   0.310s
       > ok      github.com/coredns/coredns/plugin/loop  0.317s
       > ok      github.com/coredns/coredns/plugin/metadata      0.315s
       > ok      github.com/coredns/coredns/plugin/metrics       5.347s
       > ok      github.com/coredns/coredns/plugin/metrics/vars  0.269s
       > ok      github.com/coredns/coredns/plugin/minimal       0.312s
       > ok      github.com/coredns/coredns/plugin/multisocket   0.308s
       > --- FAIL: TestNomad (0.00s)
       >     nomad_test.go:134: Failed to create Nomad client: fork/exec /usr/bin/security: operation not permitted
       > --- FAIL: TestSetupNomad (0.00s)
       >     --- FAIL: TestSetupNomad/valid_config_default_ttl (0.00s)
       >         setup_test.go:95: Test valid_config_default_ttl: expected no error but got: plugin/nomad: fork/exec /usr/bin/security: operation not permitted
       >     --- FAIL: TestSetupNomad/valid_config_custom_ttl (0.00s)
       >         setup_test.go:95: Test valid_config_custom_ttl: expected no error but got: plugin/nomad: fork/exec /usr/bin/security: operation not permitted
       >     --- FAIL: TestSetupNomad/multiple_addresses (0.00s)
       >         setup_test.go:95: Test multiple_addresses: expected no error but got: plugin/nomad: fork/exec /usr/bin/security: operation not permitted
       > FAIL
       > FAIL    github.com/coredns/coredns/plugin/nomad 0.333s
       > FAIL
       For full logs, run:
        nix log /nix/store/4cihknmisy1rdrkvqkzkv5k3s3f1jjzr-coredns-1.13.1.drv
```
