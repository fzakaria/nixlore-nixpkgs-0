From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parsedmarc: 11.0.1 -> 11.0.2
Date: Mon, 21 Sep 2026 21:28:39 +0000
Message-ID: <565001.c5767773123@nixpkgs.nixlore.dev>
In-Reply-To: <565001@nixpkgs.nixlore.dev>
References: <565001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565001#issuecomment-5767773123
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
       error:
       Failed assertions:
       - The option definition `services.dovecot2.sslCACert' in `makeTest parameters' no longer has any effect; please remove it.
       Use `settings.ssl_ca` for Dovecot 2.3, `settings.ssl_server_ca_file` for 2.4.

       - The option definition `services.dovecot2.sslServerKey' in `makeTest parameters' no longer has any effect; please remove it.
       Use `settings.ssl_key` for Dovecot 2.3, `settings.ssl_server_key_file` for 2.4.

       - The option definition `services.dovecot2.sslServerCert' in `makeTest parameters' no longer has any effect; please remove it.
       Use `settings.ssl_cert` for Dovecot 2.3, `settings.ssl_server_cert_file` for 2.4.

       - services.dovecot2: Since Dovecot 2.4, the option 'services.dovecot2.settings.dovecot_config_version' must be explicitly set.
        To retain compatibility with future updates, set the following and manually update as needed.

            services.dovecot2.settings.dovecot_config_version = "2.4.5";

        Alternatively, you can automatically update to newer versions of the configuration format, which might break compatibility with future updates.

            services.dovecot2.settings.dovecot_config_version = config.services.dovecot2.package.version;

        See <https://doc.dovecot.org/latest/installation/upgrade/2.3-to-2.4.html>.

       - services.dovecot2: Since Dovecot 2.4, the option 'services.dovecot2.settings.dovecot_storage_version' must be explicitly set.
        Set it to the oldest version the storage should stay compatible with, for example the following for the currently selected version.

            services.dovecot2.settings.dovecot_storage_version = "2.4.5";

        See <https://doc.dovecot.org/latest/installation/upgrade/2.3-to-2.4.html>.
```
The nixos tests are outdated.
