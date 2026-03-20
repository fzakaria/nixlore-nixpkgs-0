From: "con-f-use" <con-f-use@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devpi-client: 7.2.0 -> 7.2.1
Date: Fri, 20 Mar 2026 00:20:27 +0000
Message-ID: <501471.c4094563604@nixpkgs.nixlore.dev>
In-Reply-To: <501471@nixpkgs.nixlore.dev>
References: <501471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501471#issuecomment-4094563604
X-GitHub-Login: con-f-use
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`fetchPypi` seems to be using the wrong URL for download here:

build-logs:
```
trying https://files.pythonhosted.org/packages/source/d/devpi-client/devpi-client-7.2.1.tar.gz
  % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
                                 Dload  Upload  Total   Spent   Left   Speed

  0      0   0      0   0      0      0      0                              0
curl: (22) The requested URL returned error: 404
Warning: Problem (retrying all errors). Will retry in 1 second. 3 retries left.

  0      0   0      0   0      0      0      0                              0
curl: (22) The requested URL returned error: 404
Warning: Problem (retrying all errors). Will retry in 2 seconds. 2 retries 
Warning: left.

  0      0   0      0   0      0      0      0                              0
curl: (22) The requested URL returned error: 404
Warning: Problem (retrying all errors). Will retry in 4 seconds. 1 retry left.

  0      0   0      0   0      0      0      0                              0
curl: (22) The requested URL returned error: 404

trying https://pypi.io/packages/source/d/devpi-client/devpi-client-7.2.1.tar.gz
  % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
                                 Dload  Upload  Total   Spent   Left   Speed

  0      0   0      0   0      0      0      0                              0
100    122 100    122   0      0    537      0                              0
100    122 100    122   0      0    537      0                              0

  0      0   0      0   0      0      0      0                              0
100    284 100    284   0      0    637      0                              0
100    284 100    284   0      0    636      0                              0

  0      0   0      0   0      0      0      0                              0
curl: (22) The requested URL returned error: 404
Warning: Problem (retrying all errors). Will retry in 1 second. 3 retries left.

  0      0   0      0   0      0      0      0                              0
100    122 100    122   0      0   7104      0                              0
100    122 100    122   0      0   7040      0                              0

  0      0   0      0   0      0      0      0                              0
100    284 100    284   0      0   7954      0                              0
100    284 100    284   0      0   7920      0                              0

  0      0   0      0   0      0      0      0                              0
curl: (22) The requested URL returned error: 404
Warning: Problem (retrying all errors). Will retry in 2 seconds. 2 retries 
Warning: left.

  0      0   0      0   0      0      0      0                              0
100    122 100    122   0      0   2233      0                              0
100    122 100    122   0      0   2227      0                              0

  0      0   0      0   0      0      0      0                              0
100    284 100    284   0      0   2457      0                              0
100    284 100    284   0      0   2454      0                              0

  0      0   0      0   0      0      0      0                              0
curl: (22) The requested URL returned error: 404
Warning: Problem (retrying all errors). Will retry in 4 seconds. 1 retry left.

  0      0   0      0   0      0      0      0                              0
100    122 100    122   0      0   5867      0                              0
100    122 100    122   0      0   5824      0                              0

  0      0   0      0   0      0      0      0                              0
100    284 100    284   0      0   6261      0                              0
100    284 100    284   0      0   6242      0                              0

  0      0   0      0   0      0      0      0                              0
curl: (22) The requested URL returned error: 404
error: cannot download devpi-client-7.2.1.tar.gz from any mirror
```
- ❌ I'd expect https://pypi.io/packages/source/d/devpi-client/devpi-client-7.2.1.tar.gz to work, it doesn't (what `fetchPypi` tries to use)
- ✅ works with https://pypi.io/packages/source/d/devpi-client/devpi_client-7.2.1.tar.gz where dash is replaced by underscore
- ✅ for the old https://pypi.io/packages/source/d/devpi-client/devpi-client-7.2.0.tar.gz works with dash
- ❌ for the old https://pypi.io/packages/source/d/devpi-client/devpi_client-7.2.0tar.gz doesn't work with underscore
- ✅ https://files.pythonhosted.org/packages/82/9d/83f249ba76b90a9e1415f52b077fb3be14de54e018bed2159efa9b1e548e/devpi_client-7.2.1.tar.gz does too

Also the pypi.io domain is deprecated: https://github.com/pypi/warehouse/issues/2184 and accrding to the devpi devs, the `-` -> `_` change was due to a recent change in spec on pypi.

:shrug:
