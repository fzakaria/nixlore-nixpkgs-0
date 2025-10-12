From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/acme: automatic certificate renewal fails with outdated .lego files
Date: Sun, 12 Oct 2025 09:35:28 +0000
Message-ID: <448921.c3394105573@nixpkgs.nixlore.dev>
In-Reply-To: <448921@nixpkgs.nixlore.dev>
References: <448921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/448921#issuecomment-3394105573
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We kind of do have instructions to that effect today in the NixOS Manual, under "[Regenerating Certificates](https://nixos.org/manual/nixos/stable/#module-security-acme-regenerate)".

This doesn't seem to work for me:
```console
❯ sudo systemctl clean --what=state acme-ntfy.ymstnt.com.service            
Failed to clean unit acme-ntfy.ymstnt.com.service: Unit is not inactive or has pending job.
❯ sudo systemctl clean --what=state acme-order-renew-ntfy.ymstnt.com.service
Failed to clean unit acme-order-renew-ntfy.ymstnt.com.service: Unit is not inactive or has pending job.
❯ sudo systemctl start acme-ntfy.ymstnt.com.service
❯ sudo systemctl restart acme-order-renew-ntfy.ymstnt.com.service           
Job for acme-order-renew-ntfy.ymstnt.com.service failed because the control process exited with error code.
See "systemctl status acme-order-renew-ntfy.ymstnt.com.service" and "journalctl -xeu acme-order-renew-ntfy.ymstnt.com.service" for details.
```
> This happened again after a system update, and now deleting /var/lib/acme/.lego/<domain> doesn't work for me either.

Now I rolled back the whole `/var/lib/acme` directory from yesterday, and this fixes it, I'm so confused why it didn't work yesterday (maybe I deleted the lego data for a different domain, because I couldn't reproduce the failure for the domain I deleted the .lego data for).

> The fact that this broke after a system update is quite concerning. If deleting the domain state directory was insufficient, this could only mean a problem with the account data for that server in `/var/lib/acme/.lego/accounts`.

Deleting only the accounts didn't help for me:
```console
❯ sudo rm -rf /var/lib/acme/.lego/accounts
❯ sudo systemctl restart $(systemctl list-unit-files | grep 'acme-order-renew' | hck -f1)
Job for acme-order-renew-ntfy.ymstnt.com.service failed because the control process exited with error code.
See "systemctl status acme-order-renew-ntfy.ymstnt.com.service" and "journalctl -xeu acme-order-renew-ntfy.ymstnt.com.service" for details.
```
`/var/lib/acme/.lego/ntfy.ymstnt.com/748661661a99cbbf91d5/ntfy.ymstnt.com.json` has a link to a cert that is 404: https://acme-v02.api.letsencrypt.org/acme/cert/032d26e1bc77697ff930a1dbc2ae2b463d1a

>  I would need to see a full set of ACME logs from the post-update run to diagnose further.

@m1cr0man Sure, let me know what specifically do you need.

Here are the logs for restarting the renewal service for ntfy.ymstnt.com domain when it has erronous lego data with the 404 cert, then fixing it by deleting the lego data for this domain:

logs
```console
â¯ date; sudo systemctl restart acme-order-renew-ntfy.ymstnt.com.service
Sun Oct 12 11:28:22 AM CEST 2025
Job for acme-order-renew-ntfy.ymstnt.com.service failed because the control process exited with error code.
See "systemctl status acme-order-renew-ntfy.ymstnt.com.service" and "journalctl -xeu acme-order-renew-ntfy.ymstnt.com.service" for details.

â¯ sudo rm -rf /var/lib/acme/.lego/ntfy.ymstnt.com

â¯ date; sudo systemctl restart acme-order-renew-ntfy.ymstnt.com.service
Sun Oct 12 11:28:39 AM CEST 2025

â¯ journalctl -xeu acme-order-renew-ntfy.ymstnt.com.service
Oct 12 11:28:22 raspi-doboz systemd[1]: Starting Order (and renew) ACME certificate for ntfy.ymstnt.com...
ââ Subject: A start job for unit acme-order-renew-ntfy.ymstnt.com.service has begun execution
ââ Defined-By: systemd
ââ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
ââ 
ââ A start job for unit acme-order-renew-ntfy.ymstnt.com.service has begun execution.
ââ 
ââ The job identifier is 416730.
Oct 12 11:28:22 raspi-doboz acme-order-renew-ntfy.ymstnt.com-start[1982137]: Waiting to acquire lock in /run/acme/
Oct 12 11:28:22 raspi-doboz acme-order-renew-ntfy.ymstnt.com-start[1982137]: + set -euo pipefail
Oct 12 11:28:22 raspi-doboz acme-order-renew-ntfy.ymstnt.com-start[1982137]: + echo c13d2c8597781d2f7f1f
Oct 12 11:28:22 raspi-doboz acme-order-renew-ntfy.ymstnt.com-start[1982137]: + cmp -s domainhash.txt certificates/domainhash.txt
Oct 12 11:28:22 raspi-doboz acme-order-renew-ntfy.ymstnt.com-start[1982137]: + '[' -e certificates/ntfy.ymstnt.com.key ']'
Oct 12 11:28:22 raspi-doboz acme-order-renew-ntfy.ymstnt.com-start[1982137]: + '[' -e certificates/ntfy.ymstnt.com.crt ']'
Oct 12 11:28:22 raspi-doboz acme-order-renew-ntfy.ymstnt.com-start[1982145]: ++ find accounts -name <redacted>.key
Oct 12 11:28:22 raspi-doboz acme-order-renew-ntfy.ymstnt.com-start[1982137]: + '[' -n accounts/acme-v02.api.letsencrypt.org/<redacted>/keys/<redacted>.key ']'
Oct 12 11:28:22 raspi-doboz acme-order-renew-ntfy.ymstnt.com-start[1982137]: + lego --accept-tos --path . --email <redacted> --http --http.webroot /var/lib/acme/acme-challenge --server https://acme-v02.api.letsencrypt.org/directory --key-type ec256 -d ntfy.ymstnt.com renew --no-random-sleep --days 30
Oct 12 11:28:23 raspi-doboz acme-order-renew-ntfy.ymstnt.com-start[1982146]: 2025/10/12 11:28:23 [INFO] [ntfy.ymstnt.com] acme: renewalInfo endpoint indicates that renewal is needed
Oct 12 11:28:23 raspi-doboz acme-order-renew-ntfy.ymstnt.com-start[1982146]: 2025/10/12 11:28:23 [INFO] [ntfy.ymstnt.com] acme: Trying renewal with -3570 hours remaining
Oct 12 11:28:23 raspi-doboz acme-order-renew-ntfy.ymstnt.com-start[1982146]: 2025/10/12 11:28:23 [INFO] [ntfy.ymstnt.com] acme: Obtaining bundled SAN certificate
Oct 12 11:28:24 raspi-doboz acme-order-renew-ntfy.ymstnt.com-start[1982146]: 2025/10/12 11:28:24 acme: error: 404 :: POST :: https://acme-v02.api.letsencrypt.org/acme/new-order :: urn:ietf:params:acme:error:malformed :: Could not validate ARI 'replaces' field :: request included `replaces` field, but no current certificate with serial "032d26e1bc77697ff930a1dbc2ae2b463d1a" exists
Oct 12 11:28:24 raspi-doboz acme-order-renew-ntfy.ymstnt.com-start[1982137]: + is_expiration_skippable out/full.pem
Oct 12 11:28:24 raspi-doboz acme-order-renew-ntfy.ymstnt.com-start[1982137]: + pem=out/full.pem
Oct 12 11:28:24 raspi-doboz acme-order-renew-ntfy.ymstnt.com-start[1982137]: + [[ -e out/full.pem ]]
Oct 12 11:28:24 raspi-doboz acme-order-renew-ntfy.ymstnt.com-start[1982154]: ++ set -euxo pipefail
Oct 12 11:28:24 raspi-doboz acme-order-renew-ntfy.ymstnt.com-start[1982155]: ++ openssl x509 -noout -enddate
Oct 12 11:28:24 raspi-doboz acme-order-renew-ntfy.ymstnt.com-start[1982156]: ++ grep notAfter
Oct 12 11:28:24 raspi-doboz acme-order-renew-ntfy.ymstnt.com-start[1982157]: ++ sed -e 's/^notAfter=//'
Oct 12 11:28:24 raspi-doboz acme-order-renew-ntfy.ymstnt.com-start[1982137]: + expiration_line='May 16 15:12:41 2025 GMT'
Oct 12 11:28:24 raspi-doboz acme-order-renew-ntfy.ymstnt.com-start[1982137]: + [[ -n May 16 15:12:41 2025 GMT ]]
Oct 12 11:28:24 raspi-doboz acme-order-renew-ntfy.ymstnt.com-start[1982158]: ++ date -d 'May 16 15:12:41 2025 GMT' +%s
Oct 12 11:28:24 raspi-doboz acme-order-renew-ntfy.ymstnt.com-start[1982137]: + expiration_date=1747408361
Oct 12 11:28:24 raspi-doboz acme-order-renew-ntfy.ymstnt.com-start[1982159]: ++ date +%s
Oct 12 11:28:24 raspi-doboz acme-order-renew-ntfy.ymstnt.com-start[1982137]: + now=1760261304
Oct 12 11:28:24 raspi-doboz acme-order-renew-ntfy.ymstnt.com-start[1982137]: + expiration_s=-12852943
Oct 12 11:28:24 raspi-doboz acme-order-renew-ntfy.ymstnt.com-start[1982137]: + expiration_days=-148
Oct 12 11:28:24 raspi-doboz acme-order-renew-ntfy.ymstnt.com-start[1982137]: + [[ -148 -gt 30 ]]
Oct 12 11:28:24 raspi-doboz acme-order-renew-ntfy.ymstnt.com-start[1982137]: + exit 11
Oct 12 11:28:24 raspi-doboz systemd[1]: acme-order-renew-ntfy.ymstnt.com.service: Main process exited, code=exited, status=11/n/a
ââ Subject: Unit process exited
ââ Defined-By: systemd
ââ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
ââ 
ââ An ExecStart= process belonging to unit acme-order-renew-ntfy.ymstnt.com.service has exited.
ââ 
ââ The process' exit code is 'exited' and its exit status is 11.
Oct 12 11:28:24 raspi-doboz systemd[1]: acme-order-renew-ntfy.ymstnt.com.service: Failed with result 'exit-code'.
ââ Subject: Unit failed
ââ Defined-By: systemd
ââ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
ââ 
ââ The unit acme-order-renew-ntfy.ymstnt.com.service has entered the 'failed' state with result 'exit-code'.
Oct 12 11:28:24 raspi-doboz systemd[1]: Failed to start Order (and renew) ACME certificate for ntfy.ymstnt.com.
ââ Subject: A start job for unit acme-order-renew-ntfy.ymstnt.com.service has failed
ââ Defined-By: systemd
ââ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
ââ 
ââ A start job for unit acme-order-renew-ntfy.ymstnt.com.service has finished with a failure.
ââ 
ââ The job identifier is 416730 and the job result is failed.
Oct 12 11:28:24 raspi-doboz systemd[1]: acme-order-renew-ntfy.ymstnt.com.service: Consumed 480ms CPU time, 73.9M memory peak, 63.4M read from disk, 6.2K incoming IP traffic, 3.6K outgoing IP traffic.
ââ Subject: Resources consumed by unit runtime
ââ Defined-By: systemd
ââ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
ââ 
ââ The unit acme-order-renew-ntfy.ymstnt.com.service completed and consumed the indicated resources.
Oct 12 11:28:40 raspi-doboz systemd[1]: Starting Order (and renew) ACME certificate for ntfy.ymstnt.com...
ââ Subject: A start job for unit acme-order-renew-ntfy.ymstnt.com.service has begun execution
ââ Defined-By: systemd
ââ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
ââ 
ââ A start job for unit acme-order-renew-ntfy.ymstnt.com.service has begun execution.
ââ 
ââ The job identifier is 416842.
Oct 12 11:28:40 raspi-doboz acme-order-renew-ntfy.ymstnt.com-start[1982242]: Waiting to acquire lock in /run/acme/
Oct 12 11:28:40 raspi-doboz acme-order-renew-ntfy.ymstnt.com-start[1982242]: + set -euo pipefail
Oct 12 11:28:40 raspi-doboz acme-order-renew-ntfy.ymstnt.com-start[1982242]: + echo c13d2c8597781d2f7f1f
Oct 12 11:28:40 raspi-doboz acme-order-renew-ntfy.ymstnt.com-start[1982242]: + cmp -s domainhash.txt certificates/domainhash.txt
Oct 12 11:28:40 raspi-doboz acme-order-renew-ntfy.ymstnt.com-start[1982242]: + lego --accept-tos --path . --email <redacted> --http --http.webroot /var/lib/acme/acme-challenge --server https://acme-v02.api.letsencrypt.org/directory --key-type ec256 -d ntfy.ymstnt.com run
Oct 12 11:28:40 raspi-doboz acme-order-renew-ntfy.ymstnt.com-start[1982250]: 2025/10/12 11:28:40 [INFO] [ntfy.ymstnt.com] acme: Obtaining bundled SAN certificate
Oct 12 11:28:41 raspi-doboz acme-order-renew-ntfy.ymstnt.com-start[1982250]: 2025/10/12 11:28:41 [INFO] [ntfy.ymstnt.com] AuthURL: https://acme-v02.api.letsencrypt.org/acme/authz/2010359227/596635127671
Oct 12 11:28:41 raspi-doboz acme-order-renew-ntfy.ymstnt.com-start[1982250]: 2025/10/12 11:28:41 [INFO] [ntfy.ymstnt.com] acme: authorization already valid; skipping challenge
Oct 12 11:28:41 raspi-doboz acme-order-renew-ntfy.ymstnt.com-start[1982250]: 2025/10/12 11:28:41 [INFO] [ntfy.ymstnt.com] acme: Validations succeeded; requesting certificates
Oct 12 11:28:41 raspi-doboz acme-order-renew-ntfy.ymstnt.com-start[1982250]: 2025/10/12 11:28:41 [INFO] [ntfy.ymstnt.com] Server responded with a certificate.
Oct 12 11:28:42 raspi-doboz acme-order-renew-ntfy.ymstnt.com-start[1982242]: + mv domainhash.txt certificates/
Oct 12 11:28:42 raspi-doboz acme-order-renew-ntfy.ymstnt.com-start[1982242]: + touch out/acme-success
Oct 12 11:28:42 raspi-doboz acme-order-renew-ntfy.ymstnt.com-start[1982242]: + cmp -s certificates/ntfy.ymstnt.com.crt out/fullchain.pem
Oct 12 11:28:42 raspi-doboz acme-order-renew-ntfy.ymstnt.com-start[1982242]: + touch out/renewed
Oct 12 11:28:42 raspi-doboz acme-order-renew-ntfy.ymstnt.com-start[1982242]: + echo Installing new certificate
Oct 12 11:28:42 raspi-doboz acme-order-renew-ntfy.ymstnt.com-start[1982242]: Installing new certificate
Oct 12 11:28:42 raspi-doboz acme-order-renew-ntfy.ymstnt.com-start[1982242]: + cp -vp certificates/ntfy.ymstnt.com.crt out/fullchain.pem
Oct 12 11:28:42 raspi-doboz acme-order-renew-ntfy.ymstnt.com-start[1982263]: 'certificates/ntfy.ymstnt.com.crt' -> 'out/fullchain.pem'
Oct 12 11:28:42 raspi-doboz acme-order-renew-ntfy.ymstnt.com-start[1982242]: + cp -vp certificates/ntfy.ymstnt.com.key out/key.pem
Oct 12 11:28:42 raspi-doboz acme-order-renew-ntfy.ymstnt.com-start[1982264]: 'certificates/ntfy.ymstnt.com.key' -> 'out/key.pem'
Oct 12 11:28:42 raspi-doboz acme-order-renew-ntfy.ymstnt.com-start[1982242]: + cp -vp certificates/ntfy.ymstnt.com.issuer.crt out/chain.pem
Oct 12 11:28:42 raspi-doboz acme-order-renew-ntfy.ymstnt.com-start[1982265]: 'certificates/ntfy.ymstnt.com.issuer.crt' -> 'out/chain.pem'
Oct 12 11:28:42 raspi-doboz acme-order-renew-ntfy.ymstnt.com-start[1982242]: + ln -sf fullchain.pem out/cert.pem
Oct 12 11:28:42 raspi-doboz acme-order-renew-ntfy.ymstnt.com-start[1982242]: + cat out/key.pem out/fullchain.pem
Oct 12 11:28:42 raspi-doboz acme-order-renew-ntfy.ymstnt.com-start[1982242]: + for fixpath in out certificates
Oct 12 11:28:42 raspi-doboz acme-order-renew-ntfy.ymstnt.com-start[1982242]: + '[' -d out ']'
Oct 12 11:28:42 raspi-doboz acme-order-renew-ntfy.ymstnt.com-start[1982242]: + chmod -R u=rwX,g=rX,o= out
Oct 12 11:28:42 raspi-doboz acme-order-renew-ntfy.ymstnt.com-start[1982242]: + chown -R acme:shared out
Oct 12 11:28:42 raspi-doboz acme-order-renew-ntfy.ymstnt.com-start[1982242]: + for fixpath in out certificates
Oct 12 11:28:42 raspi-doboz acme-order-renew-ntfy.ymstnt.com-start[1982242]: + '[' -d certificates ']'
Oct 12 11:28:42 raspi-doboz acme-order-renew-ntfy.ymstnt.com-start[1982242]: + chmod -R u=rwX,g=rX,o= certificates
Oct 12 11:28:42 raspi-doboz acme-order-renew-ntfy.ymstnt.com-start[1982242]: + chown -R acme:shared certificates
Oct 12 11:28:42 raspi-doboz acme-order-renew-ntfy.ymstnt.com-start[1982242]: + chmod -R u=rwX,g=,o= accounts/.
Oct 12 11:28:42 raspi-doboz systemd[1]: acme-order-renew-ntfy.ymstnt.com.service: Deactivated successfully.
ââ Subject: Unit succeeded
ââ Defined-By: systemd
ââ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
ââ 
ââ The unit acme-order-renew-ntfy.ymstnt.com.service has successfully entered the 'dead' state.
Oct 12 11:28:42 raspi-doboz systemd[1]: Finished Order (and renew) ACME certificate for ntfy.ymstnt.com.
ââ Subject: A start job for unit acme-order-renew-ntfy.ymstnt.com.service has finished successfully
ââ Defined-By: systemd
ââ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
ââ 
ââ A start job for unit acme-order-renew-ntfy.ymstnt.com.service has finished successfully.
ââ 
ââ The job identifier is 416842.
Oct 12 11:28:42 raspi-doboz systemd[1]: acme-order-renew-ntfy.ymstnt.com.service: Consumed 387ms CPU time, 11.8M memory peak, 100K read from disk, 8K written to disk, 14.7K incoming IP traffic, 6.8K outgoing IP traffic.
ââ Subject: Resources consumed by unit runtime
ââ Defined-By: systemd
ââ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
ââ 
ââ The unit acme-order-renew-ntfy.ymstnt.com.service completed and consumed the indicated resources.
```
(I think the update itself is not the root cause, it just triggers a restart for renewal units and that's when I see them failing.)
