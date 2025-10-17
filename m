From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/komga: Fails to resolve DNS inside service
Date: Fri, 17 Oct 2025 03:43:42 +0000
Message-ID: <452799.c3413713086@nixpkgs.nixlore.dev>
In-Reply-To: <452799@nixpkgs.nixlore.dev>
References: <452799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/452799#issuecomment-3413713086
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

setting my issuer to ipv6.google.com doesn't fail to resolve the URL but excepts because the configuration returned from the URL is invalid:
```
Oct 16 23:34:22 bard komga[2965941]: 2025-10-16T23:34:22.388-04:00  WARN 2965941 --- [           main] ConfigServletWebServerApplicationContext : Exception encountered during context initialization - cancelling refresh attempt: org.springframework.beans.factory.UnsatisfiedDependencyException: Error creating bean with name 'securityConfiguration' defined in URL [jar:nested:/nix/store/vgy7ajji0jjaysnbl547c6n842g2hri3-komga-1.23.5.jar/!BOOT-INF/classes/!/org/gotson/komga/infrastructure/security/SecurityConfiguration.class]: Unsatisfied dependency expressed through constructor parameter 12: Error creating bean with name 'clientRegistrationRepository' defined in class path resource [org/springframework/boot/autoconfigure/security/oauth2/client OAuth2ClientConfigurations$ClientRegistrationRepositoryConfiguration.class]: Failed to instantiate [org.springframework.security.oauth2.client.registration.InMemoryClientRegistrationRepository]: Factory method 'clientRegistrationRepository' threw exception with message: Unable to resolve Configuration with the provided Issuer of "https://ipv6.google.com/application/o/komga/"
```

Instead of getting "no such host" the above exception causes a restart loop so I'm not seeing the same issue you are.

Maybe the komga docker container you're running is resolving DNS differently from the host OS? Can you run with `--net=host` and see if you still experience the issue?
