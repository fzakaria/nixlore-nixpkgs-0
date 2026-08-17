From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pyscf: support aarch64-linux
Date: Mon, 17 Aug 2026 20:36:03 +0000
Message-ID: <553667.c5319949871@nixpkgs.nixlore.dev>
In-Reply-To: <553667@nixpkgs.nixlore.dev>
References: <553667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553667#issuecomment-5319949871
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've added pytest-xdist because the tests take forever to execute and they fail with some precission errors:

```
pyscf-aarch64-linux> =========================== short test summary info ============================
pyscf-aarch64-linux> FAILED pyscf/dft/test/test_xc_deriv.py::KnownValues::test_xcfun_gga_deriv3 - AssertionError: np.float64(61.29036878193979) != 61.29042037001073 within 9...
pyscf-aarch64-linux> FAILED pyscf/dft/test/test_xcfun.py::KnownValues::test_vs_libxc_rks - AssertionError: np.float64(0.12569174716294995) != 0 within 3 places (np.fl...
pyscf-aarch64-linux> FAILED pyscf/dft/test/test_xcfun.py::KnownValues::test_vs_libxc_uks - AssertionError: np.float64(0.09895305807876882) != 0 within 8 places (np.fl...
pyscf-aarch64-linux> FAILED pyscf/adc/test/test_uadc/test_ee_rohf_O2.py::KnownValues::test_ee_adc2x - AttributeError: 'UADCIP' object has no attribute 'f_ov'
pyscf-aarch64-linux> FAILED pyscf/adc/test/test_uadc/test_ee_df_F2.py::KnownValues::test_ee_adc2x - AssertionError: np.float64(0.46492167435620896) != 0.3737913888 within 6 pl...
pyscf-aarch64-linux> FAILED pyscf/adc/test/test_uadc/test_ee_df_F2.py::KnownValues::test_ee_adc2x_cis - NotImplementedError: Guess type not implemented
pyscf-aarch64-linux> FAILED pyscf/adc/test/test_uadc/test_ee_rohf_O2.py::KnownValues::test_ee_adc3 - AttributeError: 'UADCIP' object has no attribute 'f_ov'
pyscf-aarch64-linux> ===== 7 failed, 3032 passed, 55 skipped, 351 warnings in 904.27s (0:15:04) =====
```
