From: "puffnfresh" <puffnfresh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: keycloak: not reproducible
Date: Wed, 24 Sep 2025 23:25:58 +0000
Message-ID: <445902.c3331001275@nixpkgs.nixlore.dev>
In-Reply-To: <445902@nixpkgs.nixlore.dev>
References: <445902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445902#issuecomment-3331001275
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's actually a lot deeper. The caching of configuration seems to use non-deterministic identifiers!
```diff
$ diff -u <(javap -p -classpath qifg0f6jn1blfnvgdj242yz9wjn5k2bb-keycloak-26.3.4 'org/keycloak/authorization/jpa/entities/PermissionTicketEntity$HibernateProxy') <(javap -p -classpath qifg0f6jn1blfnvgdj242yz9wjn5k2bb-keycloak-26.3.4.check/ 'org/keycloak/authorization/jpa/entities/PermissionTicketEntity$HibernateProxy')
--- /dev/fd/63	2025-09-25 09:24:43.547612561 +1000
+++ /dev/fd/62	2025-09-25 09:24:43.548612568 +1000
@@ -1,48 +1,48 @@
 public class org.keycloak.authorization.jpa.entities.PermissionTicketEntity$HibernateProxy extends org.keycloak.authorization.jpa.entities.PermissionTicketEntity implements org.hibernate.proxy.HibernateProxy,org.hibernate.proxy.ProxyConfiguration {
   private org.hibernate.proxy.ProxyConfiguration$Interceptor $$_hibernate_interceptor;
-  private static final java.lang.reflect.Method cachedValue$fZjvdPmv$80om4s0;
-  private static final java.lang.reflect.Method cachedValue$fZjvdPmv$7ujgcf0;
-  private static final java.lang.reflect.Method cachedValue$fZjvdPmv$1j6non1;
-  private static final java.lang.reflect.Method cachedValue$fZjvdPmv$pfaono3;
-  private static final java.lang.reflect.Method cachedValue$fZjvdPmv$13141s3;
-  private static final java.lang.reflect.Method cachedValue$fZjvdPmv$1cdj6b2;
-  private static final java.lang.reflect.Method cachedValue$fZjvdPmv$1801cr3;
-  private static final java.lang.reflect.Method cachedValue$fZjvdPmv$d04b723;
-  private static final java.lang.reflect.Method cachedValue$fZjvdPmv$4cscpe1;
-  private static final java.lang.reflect.Method cachedValue$fZjvdPmv$m07p4b0;
-  private static final java.lang.reflect.Method cachedValue$fZjvdPmv$9tejmg1;
-  private static final java.lang.reflect.Method cachedValue$fZjvdPmv$92kjs93;
-  private static final java.lang.reflect.Method cachedValue$fZjvdPmv$gpia792;
-  private static final java.lang.reflect.Method cachedValue$fZjvdPmv$avajg71;
-  private static final java.lang.reflect.Method cachedValue$fZjvdPmv$8ns8ap2;
-  private static final java.lang.reflect.Method cachedValue$fZjvdPmv$1ohnpe0;
-  private static final java.lang.reflect.Method cachedValue$fZjvdPmv$j970n03;
-  private static final java.lang.reflect.Method cachedValue$fZjvdPmv$qj8sco0;
-  private static final java.lang.reflect.Method cachedValue$fZjvdPmv$84rlpl0;
-  private static final java.lang.reflect.Method cachedValue$fZjvdPmv$810nk92;
-  private static final java.lang.reflect.Method cachedValue$fZjvdPmv$o23rrk2;
-  private static final java.lang.reflect.Method cachedValue$fZjvdPmv$cks2bt3;
-  private static final java.lang.reflect.Method cachedValue$fZjvdPmv$n6fria3;
-  private static final java.lang.reflect.Method cachedValue$fZjvdPmv$7m9oaq0;
-  private static final java.lang.reflect.Method cachedValue$fZjvdPmv$kpfa4t1;
-  private static final java.lang.reflect.Method cachedValue$fZjvdPmv$3ejefc2;
-  private static final java.lang.reflect.Method cachedValue$fZjvdPmv$vocjq50;
-  private static final java.lang.reflect.Method cachedValue$fZjvdPmv$fc7ci73;
-  private static final java.lang.reflect.Method cachedValue$fZjvdPmv$1gu92o2;
-  private static final java.lang.reflect.Method cachedValue$fZjvdPmv$ob902v3;
-  private static final java.lang.reflect.Method cachedValue$fZjvdPmv$mk5o922;
-  private static final java.lang.reflect.Method cachedValue$fZjvdPmv$cme9eh0;
-  private static final java.lang.reflect.Method cachedValue$fZjvdPmv$tf300o3;
-  private static final java.lang.reflect.Method cachedValue$fZjvdPmv$5as7802;
-  private static final java.lang.reflect.Method cachedValue$fZjvdPmv$rce9jn3;
-  private static final java.lang.reflect.Method cachedValue$fZjvdPmv$8vbil50;
-  private static final java.lang.reflect.Method cachedValue$fZjvdPmv$1c8pd60;
-  private static final java.lang.reflect.Method cachedValue$fZjvdPmv$01tjff0;
-  private static final java.lang.reflect.Method cachedValue$fZjvdPmv$kt010a2;
-  private static final java.lang.reflect.Method cachedValue$fZjvdPmv$3nhnp91;
-  private static final java.lang.reflect.Method cachedValue$fZjvdPmv$ifa2pb0;
-  private static final java.lang.reflect.Method cachedValue$fZjvdPmv$c6epel1;
-  private static final java.lang.reflect.Method cachedValue$fZjvdPmv$hb9a3i0;
+  private static final java.lang.reflect.Method cachedValue$govPKmxv$80om4s0;
+  private static final java.lang.reflect.Method cachedValue$govPKmxv$7ujgcf0;
+  private static final java.lang.reflect.Method cachedValue$govPKmxv$1j6non1;
+  private static final java.lang.reflect.Method cachedValue$govPKmxv$pfaono3;
+  private static final java.lang.reflect.Method cachedValue$govPKmxv$13141s3;
+  private static final java.lang.reflect.Method cachedValue$govPKmxv$1cdj6b2;
+  private static final java.lang.reflect.Method cachedValue$govPKmxv$1801cr3;
+  private static final java.lang.reflect.Method cachedValue$govPKmxv$d04b723;
+  private static final java.lang.reflect.Method cachedValue$govPKmxv$4cscpe1;
+  private static final java.lang.reflect.Method cachedValue$govPKmxv$m07p4b0;
+  private static final java.lang.reflect.Method cachedValue$govPKmxv$9tejmg1;
+  private static final java.lang.reflect.Method cachedValue$govPKmxv$92kjs93;
+  private static final java.lang.reflect.Method cachedValue$govPKmxv$gpia792;
+  private static final java.lang.reflect.Method cachedValue$govPKmxv$avajg71;
+  private static final java.lang.reflect.Method cachedValue$govPKmxv$8ns8ap2;
+  private static final java.lang.reflect.Method cachedValue$govPKmxv$1ohnpe0;
+  private static final java.lang.reflect.Method cachedValue$govPKmxv$j970n03;
+  private static final java.lang.reflect.Method cachedValue$govPKmxv$qj8sco0;
+  private static final java.lang.reflect.Method cachedValue$govPKmxv$84rlpl0;
+  private static final java.lang.reflect.Method cachedValue$govPKmxv$810nk92;
+  private static final java.lang.reflect.Method cachedValue$govPKmxv$o23rrk2;
+  private static final java.lang.reflect.Method cachedValue$govPKmxv$cks2bt3;
+  private static final java.lang.reflect.Method cachedValue$govPKmxv$n6fria3;
+  private static final java.lang.reflect.Method cachedValue$govPKmxv$7m9oaq0;
+  private static final java.lang.reflect.Method cachedValue$govPKmxv$kpfa4t1;
+  private static final java.lang.reflect.Method cachedValue$govPKmxv$3ejefc2;
+  private static final java.lang.reflect.Method cachedValue$govPKmxv$vocjq50;
+  private static final java.lang.reflect.Method cachedValue$govPKmxv$fc7ci73;
+  private static final java.lang.reflect.Method cachedValue$govPKmxv$1gu92o2;
+  private static final java.lang.reflect.Method cachedValue$govPKmxv$ob902v3;
+  private static final java.lang.reflect.Method cachedValue$govPKmxv$mk5o922;
+  private static final java.lang.reflect.Method cachedValue$govPKmxv$cme9eh0;
+  private static final java.lang.reflect.Method cachedValue$govPKmxv$tf300o3;
+  private static final java.lang.reflect.Method cachedValue$govPKmxv$5as7802;
+  private static final java.lang.reflect.Method cachedValue$govPKmxv$rce9jn3;
+  private static final java.lang.reflect.Method cachedValue$govPKmxv$8vbil50;
+  private static final java.lang.reflect.Method cachedValue$govPKmxv$1c8pd60;
+  private static final java.lang.reflect.Method cachedValue$govPKmxv$01tjff0;
+  private static final java.lang.reflect.Method cachedValue$govPKmxv$kt010a2;
+  private static final java.lang.reflect.Method cachedValue$govPKmxv$3nhnp91;
+  private static final java.lang.reflect.Method cachedValue$govPKmxv$ifa2pb0;
+  private static final java.lang.reflect.Method cachedValue$govPKmxv$c6epel1;
+  private static final java.lang.reflect.Method cachedValue$govPKmxv$hb9a3i0;
   protected java.lang.Object clone() throws java.lang.CloneNotSupportedException;
   public java.lang.String toString();
   public java.lang.String getId();
```
