From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [26.05] opencloud{,-web}: 7.0.0 -> 7.2.0
Date: Sun, 09 Aug 2026 13:11:16 +0000
Message-ID: <549569.c5231692012@nixpkgs.nixlore.dev>
In-Reply-To: <549569@nixpkgs.nixlore.dev>
References: <549569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549569#issuecomment-5231692012
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that nixosTests.opencloud regresses with this PR, but it has also regressed between nixos-26.05 and nixos-unstable.

error on nixos-unstable:
```
vm-test-run-opencloud> subtest: use the web interface to log in with the provisioned admin user
vm-test-run-opencloud> machine: must succeed: PYTHONUNBUFFERED=1 systemd-cat -t test-runner test-runner acme.test:9200 admin hunter2
vm-test-run-opencloud> machine # [   31.963737] test-runner[911]: Problem reading geckodriver versions: error sending request for url (https://raw.githubusercontent.com/SeleniumHQ/seleniumn
vm-test-run-opencloud> machine # [   31.967581] test-runner[911]: Exception managing firefox: error sending request for url (https://github.com/mozilla/geckodriver/releases/latest)
vm-test-run-opencloud> machine # [   33.314557] systemd[1]: Starting Time & Date Service...
vm-test-run-opencloud> machine # [   33.460859] systemd[1]: Started Time & Date Service.
vm-test-run-opencloud> machine # [   49.256968] opencloud[804]: {"level":"error","service":"idp","error":"ldap identifier backend logon connect error: LDAP Result Code 200 \"Network Error\}
vm-test-run-opencloud> machine # [   63.523724] systemd[1]: systemd-timedated.service: Deactivated successfully.
vm-test-run-opencloud> machine # [  109.597421] test-runner[911]: Traceback (most recent call last):
vm-test-run-opencloud> machine # [  109.606486] test-runner[911]:   File "/run/current-system/sw/bin/test-runner", line 26, in <module>
vm-test-run-opencloud> machine # [  109.608728] test-runner[911]:     wait.until(EC.visibility_of_element_located((By.ID, 'app-floating-action-button-com-github-opencloud-eu-web-files-floa)
vm-test-run-opencloud> machine # [  109.611513] test-runner[911]:     ~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
vm-test-run-opencloud> machine # [  109.614861] test-runner[911]:   File "/nix/store/xqzxm4ap31h6dv39hsf5xcmwcdbydhwn-python3-3.14.6-env/lib/python3.14/site-packages/selenium/webdriver/supl
vm-test-run-opencloud> machine # [  109.617621] test-runner[911]:     raise TimeoutException(message, screen, stacktrace)
vm-test-run-opencloud> machine # [  109.620368] test-runner[911]: selenium.common.exceptions.TimeoutException: Message:
vm-test-run-opencloud> machine # [  109.622217] test-runner[911]: Stacktrace:
vm-test-run-opencloud> machine # [  109.623172] test-runner[911]: RemoteError@chrome://remote/content/shared/RemoteError.sys.mjs:8:8
vm-test-run-opencloud> machine # [  109.626263] test-runner[911]: WebDriverError@chrome://remote/content/shared/webdriver/Errors.sys.mjs:169:5
vm-test-run-opencloud> machine # [  109.627961] test-runner[911]: NoSuchElementError@chrome://remote/content/shared/webdriver/Errors.sys.mjs:538:5
vm-test-run-opencloud> machine # [  109.629708] test-runner[911]: dom.find/</<@chrome://remote/content/shared/DOM.sys.mjs:137:16
```
it might be linked to the changelog item `use ldap instead of ldaps internally [https://github.com/opencloud-eu/opencloud/pull/2880]` due the ldap network error, but it's just a wild guess.
