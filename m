From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.fava-portfolio-returns: init at 2.3.0
Date: Fri, 14 Nov 2025 22:32:38 +0000
Message-ID: <461734.rc2529148641@nixpkgs.nixlore.dev>
In-Reply-To: <461734.patch.7e2a5ab7e396@nixpkgs.nixlore.dev>
References: <461734@nixpkgs.nixlore.dev> <461734.patch.7e2a5ab7e396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461734#discussion_r2529148641
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fava-portfolio-returns/default.nix b/pkgs/development/python-modules/fava-portfolio-returns/default.nix
> @@ -0,0 +1,83 @@
> [...]
> +    scipy
> +  ];
> +
> +  preInstall = ''
> +    cp ${frontend}/FavaPortfolioReturns.js src/fava_portfolio_returns/
> +  '';
> +
> +  nativeCheckInputs = [ pytestCheckHook ];

Currently failing, but not sure why exactly.

See https://github.com/NixOS/nixpkgs/issues/255262#issuecomment-3534903483

Error message
```
______ ERROR collecting src/fava_portfolio_returns/api/cash_flows_test.py ______
import file mismatch:
imported module 'fava_portfolio_returns.api.cash_flows_test' has this __file__ attribute:
  /nix/store/2zj1b4622q2r8ajgfczx7v75dydkhwxs-python3.13-fava-portfolio-returns-2.1.0/lib/python3.13/site-packages/fava_portfolio_returns/api/cash_flows_test.py
which is not the same as the test file we want to collect:
  /build/source/src/fava_portfolio_returns/api/cash_flows_test.py
HINT: remove __pycache__ / .pyc files and/or use a unique basename for your test file modules
_______ ERROR collecting src/fava_portfolio_returns/api/compare_test.py ________
import file mismatch:
imported module 'fava_portfolio_returns.api.compare_test' has this __file__ attribute:
  /nix/store/2zj1b4622q2r8ajgfczx7v75dydkhwxs-python3.13-fava-portfolio-returns-2.1.0/lib/python3.13/site-packages/fava_portfolio_returns/api/compare_test.py
which is not the same as the test file we want to collect:
  /build/source/src/fava_portfolio_returns/api/compare_test.py
HINT: remove __pycache__ / .pyc files and/or use a unique basename for your test file modules
_____ ERROR collecting src/fava_portfolio_returns/api/investments_test.py ______
import file mismatch:
imported module 'fava_portfolio_returns.api.investments_test' has this __file__ attribute:
  /nix/store/2zj1b4622q2r8ajgfczx7v75dydkhwxs-python3.13-fava-portfolio-returns-2.1.0/lib/python3.13/site-packages/fava_portfolio_returns/api/investments_test.py
which is not the same as the test file we want to collect:
  /build/source/src/fava_portfolio_returns/api/investments_test.py
HINT: remove __pycache__ / .pyc files and/or use a unique basename for your test file modules
______ ERROR collecting src/fava_portfolio_returns/api/portfolio_test.py _______
import file mismatch:
imported module 'fava_portfolio_returns.api.portfolio_test' has this __file__ attribute:
  /nix/store/2zj1b4622q2r8ajgfczx7v75dydkhwxs-python3.13-fava-portfolio-returns-2.1.0/lib/python3.13/site-packages/fava_portfolio_returns/api/portfolio_test.py
which is not the same as the test file we want to collect:
  /build/source/src/fava_portfolio_returns/api/portfolio_test.py
HINT: remove __pycache__ / .pyc files and/or use a unique basename for your test file modules
_______ ERROR collecting src/fava_portfolio_returns/returns/irr_test.py ________
import file mismatch:
imported module 'fava_portfolio_returns.returns.irr_test' has this __file__ attribute:
  /nix/store/2zj1b4622q2r8ajgfczx7v75dydkhwxs-python3.13-fava-portfolio-returns-2.1.0/lib/python3.13/site-packages/fava_portfolio_returns/returns/irr_test.py
which is not the same as the test file we want to collect:
  /build/source/src/fava_portfolio_returns/returns/irr_test.py
HINT: remove __pycache__ / .pyc files and/or use a unique basename for your test file modules
_______ ERROR collecting src/fava_portfolio_returns/returns/mdm_test.py ________
import file mismatch:
imported module 'fava_portfolio_returns.returns.mdm_test' has this __file__ attribute:
  /nix/store/2zj1b4622q2r8ajgfczx7v75dydkhwxs-python3.13-fava-portfolio-returns-2.1.0/lib/python3.13/site-packages/fava_portfolio_returns/returns/mdm_test.py
which is not the same as the test file we want to collect:
  /build/source/src/fava_portfolio_returns/returns/mdm_test.py
HINT: remove __pycache__ / .pyc files and/or use a unique basename for your test file modules
_____ ERROR collecting src/fava_portfolio_returns/returns/monetary_test.py _____
import file mismatch:
imported module 'fava_portfolio_returns.returns.monetary_test' has this __file__ attribute:
  /nix/store/2zj1b4622q2r8ajgfczx7v75dydkhwxs-python3.13-fava-portfolio-returns-2.1.0/lib/python3.13/site-packages/fava_portfolio_returns/returns/monetary_test.py
which is not the same as the test file we want to collect:
  /build/source/src/fava_portfolio_returns/returns/monetary_test.py
HINT: remove __pycache__ / .pyc files and/or use a unique basename for your test file modules
______ ERROR collecting src/fava_portfolio_returns/returns/simple_test.py ______
import file mismatch:
imported module 'fava_portfolio_returns.returns.simple_test' has this __file__ attribute:
  /nix/store/2zj1b4622q2r8ajgfczx7v75dydkhwxs-python3.13-fava-portfolio-returns-2.1.0/lib/python3.13/site-packages/fava_portfolio_returns/returns/simple_test.py
which is not the same as the test file we want to collect:
  /build/source/src/fava_portfolio_returns/returns/simple_test.py
HINT: remove __pycache__ / .pyc files and/or use a unique basename for your test file modules
_______ ERROR collecting src/fava_portfolio_returns/returns/twr_test.py ________
import file mismatch:
imported module 'fava_portfolio_returns.returns.twr_test' has this __file__ attribute:
  /nix/store/2zj1b4622q2r8ajgfczx7v75dydkhwxs-python3.13-fava-portfolio-returns-2.1.0/lib/python3.13/site-packages/fava_portfolio_returns/returns/twr_test.py
which is not the same as the test file we want to collect:
  /build/source/src/fava_portfolio_returns/returns/twr_test.py
HINT: remove __pycache__ / .pyc files and/or use a unique basename for your test file modules
=========================== short test summary info ============================
ERROR src/fava_portfolio_returns/api/cash_flows_test.py
ERROR src/fava_portfolio_returns/api/compare_test.py
ERROR src/fava_portfolio_returns/api/investments_test.py
ERROR src/fava_portfolio_returns/api/portfolio_test.py
ERROR src/fava_portfolio_returns/returns/irr_test.py
ERROR src/fava_portfolio_returns/returns/mdm_test.py
ERROR src/fava_portfolio_returns/returns/monetary_test.py
ERROR src/fava_portfolio_returns/returns/simple_test.py
ERROR src/fava_portfolio_returns/returns/twr_test.py
!!!!!!!!!!!!!!!!!!! Interrupted: 9 errors during collection !!!!!!!!!!!!!!!!!!!!
```
